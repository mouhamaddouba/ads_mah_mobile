import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/image_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_print_utils.dart';
import 'package:ads_mah_mobile/app/features/generic/image_cropper/core/utils/app_image_cropper_utils.dart';
import 'package:dio/dio.dart' as dio;
import 'package:exif/exif.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;
import 'package:image/image.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_cropping/image_cropping.dart' as ic;
import 'package:image_picker/image_picker.dart';
import 'package:image_size_getter/file_input.dart';
import 'package:image_size_getter/image_size_getter.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../../features/generic/image_editor/core/utils/app_image_editor_utils.dart';
import '../../env/env_configs.dart';
import '../../log/app_log_utils.dart';
import '../app_platform_utils.dart';
import 'app_file_utils.dart';

abstract class AppImageVideoUtils {
  static final _picker = ImagePicker();

  static Future<XFile?> xFileFromUrl({
    required String url,
  }) async {
    final response = await http.get(
      Uri.parse(
        url,
      ),
      headers: {
        'Accept': 'image/*, application/json',
        EnvConfigs.headerApplicationKey: EnvConfigs.headerApplicationValue,
      },
    );

    if (response.statusCode != 200) {
      return null;
    }

    final tempDir = await getTemporaryDirectory();
    final fileName = path.basename(
      url,
    );
    final file = File(
      '${tempDir.path}/$fileName',
    );

    await file.writeAsBytes(
      response.bodyBytes,
    );

    return XFile(
      file.path,
    );
  }

  static Future<dio.MultipartFile?> xFileToMultipartFile({
    required XFile xFile,
    String? requestVariableName,
  }) async {
    if (xFile.path.isEmpty) {
      AppPrintUtils.appPrint(
        'XFile path is empty',
      );
      return null;
    }

    final file = File(
      xFile.path,
    );

    if (!await file.exists()) {
      AppPrintUtils.appPrint(
        'File does not exist: ${xFile.path}',
      );
      return null;
    }

    final length = await file.length();
    if (length == 0) {
      AppPrintUtils.appPrint(
        'File is empty: ${xFile.path}',
      );
      return null;
    }

    final multipartFile = dio.MultipartFile.fromFile(
      file.path,
      filename: path.basename(
        file.path,
      ),
    );

    return multipartFile;
  }

  static Future<XFile?> xFileToWebpXFileWithCompress({
    required XFile originalFile,
    int quality = 100, // 0 - 100
    int maxWidth = 1920,
    int maxHeight = 1080,
  }) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final uuid = const Uuid().v4();
      final webpPath = path.join(
        tempDir.path,
        'compressed_${timestamp}_$uuid.webp',
      );

      final result = await FlutterImageCompress.compressAndGetFile(
        originalFile.path,
        webpPath,
        quality: quality,
        format: CompressFormat.webp,
        minWidth: maxWidth,
        minHeight: maxHeight,
      );

      return result != null
          ? XFile(
              result.path,
              mimeType: 'image/webp',
            )
          : null;
    } catch (exception) {
      AppPrintUtils.appPrint(
        'Compression conversion failed: $exception',
      );
      return null;
    }
  }

  static Future<XFile?> xFileToJpegXFileWithCompress({
    required XFile originalFile,
    int quality = 90, // 0 - 100
    int maxWidth = 1920,
    int maxHeight = 1080,
  }) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final uuid = const Uuid().v4();
      final jpegPath = path.join(
        tempDir.path,
        'compressed_${timestamp}_$uuid.jpg',
      );

      final result = await FlutterImageCompress.compressAndGetFile(
        originalFile.path,
        jpegPath,
        quality: quality,
        format: CompressFormat.jpeg,
        minWidth: maxWidth,
        minHeight: maxHeight,
      );

      return result != null
          ? XFile(
              result.path,
              mimeType: 'image/jpeg',
            )
          : null;
    } catch (exception) {
      AppPrintUtils.appPrint(
        'Compression conversion failed: $exception',
      );
      return null;
    }
  }

  static Future<String> xFileToBase64DataUrl({
    required XFile file,
  }) async {
    final bytes = await File(
      file.path,
    ).readAsBytes();

    final base64Data = base64Encode(
      bytes,
    );

    final mimeType = lookupMimeType(
          file.path,
        ) ??
        'image/jpeg';

    return 'data:$mimeType;base64,$base64Data';
  }

  static Future<List<XFile>> pickImagesFromGalleryForDesktop({
    required bool allowMultiple,
    bool withCropping = true,
  }) async {
    try {
      final files = await AppFileUtils.pickFiles(
        allowedExtensions: AppFileUtils.imagesTypes,
        allowMultiple: allowMultiple,
      );

      if (withCropping && files?.length == 1) {
        final croppedImage = await ImageEditorUtils.imageEditor(
          file: XFile(
            files!.first.path,
          ),
        );

        return [
          croppedImage,
        ];
      }

      final xFiles = files
              ?.map(
                (e) => XFile(
                  e.path,
                ),
              )
              .toList() ??
          [];

      return xFiles;
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        exception: exception,
        stackTrace: stackTrace,
      );
    }

    return [];
  }

  static Future<List<XFile>> pickImagesFromGallery({
    double? maxWidth,
    double? maxHeight,
    int? quality,
    bool withCropping = true,
    required bool allowMultiple,
  }) async {
    try {
      List<XFile> pickedImages = await _pickImages(
        allowMultiple: allowMultiple,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        quality: quality,
      );

      // Check if any image was picked
      if (pickedImages.isEmpty) {
        AppLogUtils.infoLog(
          message: 'No image selected from the gallery',
        );

        return [];
      }

      // TODO: Uncomment after fixing forceful webp from backend
      if (withCropping && pickedImages.length == 1) {
        // Original, imageEditor might have bugs

        // final croppedImage = await ImageEditorUtils.imageEditor(
        //   file: pickedImages.first,
        // );
        final croppedImage = await ImageEditorUtils.imageEditorWithNewPath(
          file: pickedImages.first,
        );

        return [
          croppedImage,
        ];
      }

      return pickedImages;
    } catch (error, stackTrace) {
      AppLogUtils.errorLog(
        message: 'Error occurred while picking image from Gallery',
        stackTrace: stackTrace,
      );
    }

    return [];
  }

  static Future<XFile?> cropImageWithImageCropper({
    required XFile file,
  }) async {
    try {
      final croppedImage = await ImageCropperUtils.imageCropper(
        file: file,
      );

      return croppedImage;
    } catch (error, stackTrace) {
      AppLogUtils.errorLog(
        message: 'Image cropper error',
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  static Future<List<XFile>> _pickImages({
    required bool allowMultiple,
    double? maxWidth,
    double? maxHeight,
    int? quality,
  }) async {
    return allowMultiple
        ? await _picker.pickMultiImage(
            maxWidth: maxWidth,
            maxHeight: maxHeight,
            imageQuality: quality,
          )
        : [
            await _picker.pickImage(
              source: ImageSource.gallery,
              maxWidth: maxWidth,
              maxHeight: maxHeight,
              imageQuality: quality,
            )
          ].whereType<XFile>().toList();
  }

  static Future<List<XFile>> pickImageFromCamera({
    double? maxWidth,
    double? maxHeight,
    int? quality,
    bool withCropping = true,
  }) async {
    try {
      final pickedFile = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        imageQuality: quality,
      );

      if (pickedFile == null) {
        AppLogUtils.infoLog(
          message: 'No image selected from the camera',
        );

        return [];
      }

      // Fix image rotation based on EXIF data
      final file = await fixExifRotation(
        imagePath: pickedFile.path,
      );

      final finalFile = withCropping
          ? await ImageEditorUtils.imageEditor(
              file: XFile(
                file.path,
              ),
            )
          : XFile(
              file.path,
            );

      // await saveImageToGallery(
      //   imageFile: finalFile,
      // );

      return [
        finalFile,
      ];
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        exception: exception,
        message: 'Error occurred while picking image from camera',
        stackTrace: stackTrace,
      );

      return [];
    }
  }

  static Future<List<XFile>> pickImagesFromCamera({
    double? maxWidth,
    double? maxHeight,
    int? quality,
    bool withCropping = true,
  }) async {
    if (AppPlatformUtils.isPlatformWindows || AppPlatformUtils.isPlatformMacOS) {
      final result = await AppImageVideoUtils.pickImagesFromGalleryForDesktop(
        allowMultiple: false,
        withCropping: withCropping,
      );

      return result;
    } else {
      final result = await pickImageFromCamera(
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        quality: quality,
        withCropping: withCropping,
      );

      return result;
    }
  }

  static Future<List<XFile>> pickVideoFromCamera({
    Duration maxDuration = const Duration(
      seconds: 30,
    ),
  }) async {
    try {
      final pickedFile = await _picker.pickVideo(
        source: ImageSource.camera,
        maxDuration: maxDuration,
      );

      if (pickedFile == null) {
        AppLogUtils.errorLog(
          message: 'noVideoSelectedErrorMessage',
        );

        return [];
      }

      return [
        pickedFile,
      ];
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        exception: exception,
        message: 'Error occurred while picking Video from Gallery',
        stackTrace: stackTrace,
      );

      return [];
    }
  }

  static Future<List<XFile>> pickVideoFromGallery({
    Duration maxDuration = const Duration(
      seconds: 30,
    ),
  }) async {
    try {
      final pickedFile = await _picker.pickVideo(
        source: ImageSource.gallery,
        maxDuration: maxDuration,
      );

      if (pickedFile == null) {
        AppLogUtils.errorLog(
          message: 'noVideoSelectedErrorMessage',
        );

        return [];
      }

      return [
        pickedFile,
      ];
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        exception: exception,
        message: 'Error occurred while picking Video from Gallery',
        stackTrace: stackTrace,
      );

      return [];
    }
  }

  static Future<List<XFile>> pickVideosFromGallery({
    Duration maxDuration = const Duration(
      seconds: 30,
    ),
  }) async {
    final result = await pickVideoFromGallery(
      maxDuration: maxDuration,
    );

    return result;
  }

  static Future<List<XFile>> pickVideosFromCamera({
    Duration maxDuration = const Duration(
      seconds: 30,
    ),
  }) async {
    if (AppPlatformUtils.isPlatformWindows || AppPlatformUtils.isPlatformMacOS) {
      AppLogUtils.errorLog(
        message: 'notSupportedForDesktopPlatforms',
      );

      return [];
    }

    final result = await pickVideoFromCamera(
      maxDuration: maxDuration,
    );

    return result;
  }

  static Future<File> fixExifRotation({
    required String imagePath,
  }) async {
    final originalFile = File(
      imagePath,
    );

    if (!await originalFile.exists()) {
      return originalFile;
    }

    final imageBytes = await originalFile.readAsBytes();

    final originalImage = img.decodeImage(
      imageBytes,
    );

    if (originalImage == null) {
      AppLogUtils.errorLog(
        message: 'Unable to decode image at $imagePath',
      );

      return originalFile;
    }

    if (originalImage.height >= originalImage.width) {
      AppLogUtils.errorLog(
        message: 'Image at $imagePath is already in portrait orientation',
      );

      return originalFile;
    }

    final int rotationCorrection = await getEXIFOrientationCorrection(
      imageBytes: imageBytes,
    );

    final fixedImage = img.copyRotate(
      originalImage,
      angle: rotationCorrection,
    );

    final fixedFile = await originalFile.writeAsBytes(
      img.encodeJpg(
        fixedImage,
      ),
    );

    return fixedFile;
  }

  static Future<int> getEXIFOrientationCorrection({
    required List<int> imageBytes,
  }) async {
    try {
      final exifData = await readExifFromBytes(
        imageBytes,
      );

      if (exifData.isEmpty) {
        AppLogUtils.infoLog(
          message: 'No EXIF data found in the image.',
        );

        return 0;
      }

      final imageOrientation = exifData['Image Orientation'];

      if (imageOrientation == null) {
        AppLogUtils.infoLog(
          message: 'No Image Orientation data found in the EXIF data.',
        );

        return 0;
      }

      final orientationValue = imageOrientation.values.firstAsInt();

      AppLogUtils.infoLog(
        message: 'Image Orientation: ${imageOrientation.printable}/$orientationValue',
      );

      switch (orientationValue) {
        case 6:
          return 90;
        case 3:
          return 180;
        case 8:
          return 270;
        default:
          AppLogUtils.infoLog(
            message: 'Unknown EXIF orientation value: $orientationValue. No correction needed.',
          );

          return 0;
      }
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        exception: exception,
        message: 'Error encountered while processing EXIF data',
        stackTrace: stackTrace,
      );

      return 0;
    }
  }

  static Future<List<XFile>> getPickedImageFile({
    bool isGallery = true,
    bool withCropping = true,
    required bool allowMultiple,
  }) async {
    if (isGallery) {
      if (AppPlatformUtils.isPlatformWindows) {
        final result = await AppImageVideoUtils.pickImagesFromGalleryForDesktop(
          withCropping: false,
          allowMultiple: allowMultiple,
        );

        return result;
      }

      final result = await AppImageVideoUtils.pickImagesFromGallery(
        withCropping: withCropping,
        allowMultiple: allowMultiple,
      );

      return result;
    }

    final result = await AppImageVideoUtils.pickImagesFromCamera(
      withCropping: withCropping,
    );

    return result;
  }

  static Future<XFile?> _cropImage({
    required BuildContext context,
    required String pickedFilePath,
  }) async {
    File? cropImagePicked = File(
      pickedFilePath,
    );

    cropImagePicked = await cropImage(
      context: context,
      imagePath: cropImagePicked.path,
    );

    return cropImagePicked != null
        ? XFile(
            cropImagePicked.path,
          )
        : null;
  }

  static Future<File?> cropImage({
    required BuildContext context,
    required String imagePath,
  }) async {
    if (AppPlatformUtils.isDesktop) {
      final croppedBytes = await ic.ImageCropping.cropImage(
        context: context,
        imageBytes: File(imagePath).readAsBytesSync(),
        onImageStartLoading: () {
          // showLoader();
        },
        onImageEndLoading: () {
          // hideLoader();
        },
        selectedImageRatio: ic.CropAspectRatio.fromRation(ic.ImageRatio.RATIO_1_1),
        squareCircleColor: Colors.black,
        // defaultTextColor: Colors.orange,
        // selectedTextColor: Colors.black,
        colorForWhiteSpace: Colors.grey,
        onImageDoneListener: (data) {},
      );

      if (croppedBytes != null) {
        File? croppedFile = File(
          AppFileUtils.getThumbnailFilePath(
            filePath: imagePath,
          ),
        );

        croppedFile.writeAsBytes(
          croppedBytes,
        );

        return croppedFile;
      }
    } else {
      CroppedFile? croppedFile = await ImageCropper().cropImage(
        sourcePath: imagePath,
        aspectRatio: CropAspectRatio(
          ratioX: 1,
          ratioY: 1,
        ),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Cropper',
            toolbarColor: context.theme.colorScheme.primary,
            toolbarWidgetColor: context.theme.colorScheme.surface,
            initAspectRatio: CropAspectRatioPreset.square,
            lockAspectRatio: true,
            cropStyle: CropStyle.circle,
          ),
          IOSUiSettings(
            title: 'Cropper',
          )
        ],
      );

      File? file;
      if (croppedFile != null) {
        file = File(
          croppedFile.path,
        );
      } else {
        file = null;
      }

      return file;
    }
    return null;
  }

  static Future<File?> compressImage({
    required XFile srcFile,
    required String dstPath,
    required int quality,
    required int maxWidth,
    required int maxHeight,
  }) async {
    final image = decodeImage(
      await File(
        srcFile.path,
      ).readAsBytes(),
    );

    if (image == null) {
      return null;
    }

    final aspectRatio = maxWidth / maxHeight;
    final newWidth = maxWidth;

    final croppedResized = image.cropAndResize(
      aspectRatio,
      newWidth,
    );

    final jpegBytes = encodeJpg(
      croppedResized,
      quality: quality,
    );

    final croppedImageFile = await File(
      dstPath,
    ).writeAsBytes(
      jpegBytes,
    );

    return croppedImageFile;
  }

  static int getQuality(
    String quality,
  ) {
    if (quality == Quality.low.toString()) {
      return 60;
    } else if (quality == Quality.medium.toString()) {
      return 60;
    } else if (quality == Quality.high.toString()) {
      return 90;
    } else {
      return 100;
    }
  }

  static CompressFormat getCompressFormat(String path) {
    // TODO:
    // return CompressFormat.png;
    final fileExtension = path
        .split(
          '/',
        )
        .last
        .split(
          '.',
        )
        .last;

    switch (fileExtension) {
      case 'jpeg':
        {
          return CompressFormat.jpeg;
        }
      case 'jpg':
        {
          return CompressFormat.jpeg;
        }
      case 'png':
        {
          return CompressFormat.png;
        }
      case 'heic':
        {
          return CompressFormat.heic;
        }
      case 'webp':
        {
          return CompressFormat.webp;
        }
      default:
        {
          return CompressFormat.png;
        }
    }
  }

  static Size getImageSize({
    required String imageFilePath,
  }) {
    final file = File(
      imageFilePath,
    );

    Size size = const Size(
      100,
      100,
    );
    try {
      size = ImageSizeGetter.getSize(
        FileInput(
          file,
        ),
      );
    } on UnsupportedError catch (e) {
      AppLogUtils.errorLog(
        message: 'getImageSize',
        exception: e,
      );
    }

    return size;
  }

  static Uint8List? getImageBytesFor({
    required String path,
  }) {
    if (path.isNotEmpty) {
      File f = File(
        path,
      );

      if (f.existsSync()) {
        return f.readAsBytesSync();
      }
    }

    return null;
  }

  static Future<Uint8List?> getAssetsBytesFor({
    required String path,
  }) async {
    if (path.isNotEmpty) {
      return (await rootBundle.load(path)).buffer.asUint8List();
    }

    return null;
  }
}

class ScaledImage {
  Uint8List? image;
  Size size;

  ScaledImage({
    required this.image,
    required this.size,
  });
}

enum Quality {
  low,
  medium,
  high,
}
