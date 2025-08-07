import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/app_docs_types_enum.dart';
import 'package:external_path/external_path.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path_helper;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../log/app_log_utils.dart';
import '../../values/constants/app_constants.dart';
import '../../values/constants/enums/app_enums.dart';
import 'app_image_video_utils.dart';

abstract class AppFileUtils {
  // Assigned when app launched
  static var appDirectoryPath = '';

  static const imagesTypes = [
    'jpeg',
    'jpg',
    'png',
  ];
  static const videosTypes = [
    'mp4',
    '3gp',
    'mov',
  ];
  static const imagesAndVideosTypes = [
    'jpeg',
    'jpg',
    'png',
    'mp4',
    '3gp',
  ];
  static const audiosTypes = [
    'mp3',
    'm4a',
    'wav',
    'ogg',
    'amr',
  ];
  static final docsTypes = AppDocsTypesEnum.extensions;

  static Future<String> getAppFilesDirectoryPath() async {
    if (kIsWeb) {
      // Return a path for web, or handle web storage differently.
      // This might be a key for LocalStorage, or something else depending on your needs.
      return 'web_storage_key';
    }

    final applicationSupportDirectory = await getApplicationSupportDirectory();

    final appDirectory = path_helper.join(
      applicationSupportDirectory.path.trim(),
      AppConstants.appToken,
    );

    return appDirectory;
  }

  static Future<String?> getDownloadsDirectoryPath() async {
    late String path;

    if (Platform.isAndroid) {
      path = await ExternalPath.getExternalStoragePublicDirectory(
        ExternalPath.DIRECTORY_DOWNLOAD,
      );
    }

    if (Platform.isIOS) {
      final directory = await getApplicationDocumentsDirectory();
      path = directory.path;
    }

    return path;
  }

  static String getSubjectDirectoryPath({
    required String subjectId,
  }) {
    return path_helper.join(
      appDirectoryPath,
      AppConstants.learning,
      AppConstants.subjects,
      subjectId,
    );
  }

  static String getVideoDirectoryPath({
    required String subjectId,
    required String videoId,
  }) {
    return path_helper.join(
      appDirectoryPath,
      AppConstants.learning,
      AppConstants.subjects,
      subjectId,
      AppConstants.protectedToken,
      AppConstants.eduVideosToken,
      videoId,
    );
  }

  static String getSubjectsDirectoryPath() {
    return path_helper.join(
      appDirectoryPath,
      AppConstants.learning,
      AppConstants.subjects,
    );
  }

  static String getLearningDirectoryPath() {
    return path_helper.join(
      appDirectoryPath,
      AppConstants.learning,
    );
  }

  static String getDecryptedDirectoryPath() {
    return path_helper.join(
      appDirectoryPath,
      '.${AppConstants.decryptedToken}',
    );
  }

  static String getDecryptedFilePath({
    required String filePath,
    bool asTemp = false,
  }) {
    final suffix = asTemp ? '.${AppConstants.tempToken}' : '';
    final fileName = '${filePath.fileName}$suffix';

    return path_helper.join(
      getDecryptedDirectoryPath(),
      fileName,
    );
  }

  static String getSubjectItemPath({
    required String subjectId,
    required String path,
  }) {
    return path_helper.join(
      getSubjectDirectoryPath(
        subjectId: subjectId,
      ),
      path,
    );
  }

  static String getDefaultFileCaption({
    required AppFileTypeEnum appFileTypeEnum,
  }) {
    return '${appFileTypeEnum.name.toUpperCase()}_${DateTime.now().millisecondsSinceEpoch}';
  }

  static String getFileTypeDirectoryPath(
    AppFileTypeEnum appFileType,
  ) {
    if (appFileType == AppFileTypeEnum.image) {
      return AppConstants.imagesToken;
    } else if (appFileType == AppFileTypeEnum.video) {
      return AppConstants.videosToken;
    } else if (appFileType == AppFileTypeEnum.audio) {
      return AppConstants.audiosToken;
    } else if (appFileType == AppFileTypeEnum.file) {
      return AppConstants.filesToken;
    }
    return '';
  }

  static AppFileTypeEnum? getAppFileTypeFromAttachmentType(
    AppAttachmentTypeEnum appAttachmentType, {
    String path = '',
  }) {
    if (appAttachmentType == AppAttachmentTypeEnum.photo) {
      return AppFileTypeEnum.image;
    }

    if (appAttachmentType == AppAttachmentTypeEnum.recordAudio) {
      return AppFileTypeEnum.audio;
    }

    if (appAttachmentType == AppAttachmentTypeEnum.video) {
      return AppFileTypeEnum.video;
    }

    if (appAttachmentType == AppAttachmentTypeEnum.file) {
      return AppFileTypeEnum.file;
    }

    if (appAttachmentType == AppAttachmentTypeEnum.gallery) {
      final fileExtension = path.split('/').last.split('.').last;

      if (AppFileUtils.videosTypes.contains(fileExtension)) {
        return AppFileTypeEnum.video;
      }
      return AppFileTypeEnum.image;
    }

    if (appAttachmentType == AppAttachmentTypeEnum.pickAudio) {
      return AppFileTypeEnum.audio;
    }

    return null;
  }

  static Future<void> deleteFile(
    String filePath,
  ) async {
    try {
      final file = File(
        filePath,
      );

      final isExist = await file.exists();

      if (isExist) {
        await file.delete();
      }
    } catch (e) {
      AppLogUtils.errorLog(
        message: 'deleteFile',
        exception: e,
      );
    }
  }

  static Future<bool> exists(
    String filePath,
  ) async {
    try {
      final file = File(
        filePath,
      );

      return await file.exists();
    } catch (e) {
      AppLogUtils.errorLog(
        message: 'exists',
        exception: e,
      );
    }

    return await Future.value(false);
  }

  static Future<void> deleteFileAll(
    List<String> filePaths,
  ) async {
    try {
      for (var path in filePaths) {
        await deleteFile(
          path,
        );
      }
    } catch (e) {
      AppLogUtils.errorLog(
        message: 'deleteFile',
        exception: e,
      );
    }
  }

  static Future<String> createDirectory(
    String path,
  ) async {
    final directory = Directory(
      path,
    );

    final isExist = await directory.exists();

    if (!isExist) {
      await directory.create(
        recursive: true,
      );
    }

    return directory.path;
  }

  static Future<String> deleteDirectory(
    String path,
  ) async {
    final directory = Directory(
      path,
    );

    final isExist = await directory.exists();

    if (isExist) {
      directory.delete(
        recursive: true,
      );
    }

    return directory.path;
  }

  static String deleteDirectorySync(
    String path,
  ) {
    final directory = Directory(
      path,
    );

    final isExist = directory.existsSync();

    if (isExist) {
      directory.deleteSync(
        recursive: true,
      );
    }

    return directory.path;
  }

  static void deleteDecryptedDirectory() {
    final decryptedDirectoryPath = getDecryptedDirectoryPath();

    deleteDirectorySync(
      decryptedDirectoryPath,
    );
  }

  static Future<File> copyXFile({
    required XFile srcFile,
    required String dstPath,
  }) async {
    final file = File(
      srcFile.path,
    );

    return await file.copy(
      dstPath,
    );
  }

  static Future<File> copyFile({
    required File srcFile,
    required String dstPath,
  }) async {
    return await srcFile.copy(
      dstPath,
    );
  }

  static String getUniqueFileName({
    required File srcFile,
  }) {
    final fileExtension = srcFile.path.split('/').last.split('.').last;

    final fileUuid = const Uuid().v4();

    return '$fileUuid.$fileExtension';
  }

  static String getThumbnailFileName({
    required String fileName,
  }) {
    final fileExtension = fileName
        .split(
          '.',
        )
        .last;

    final fileNameWithoutExtension = fileName
        .split(
          '.',
        )
        .first;

    return '$fileNameWithoutExtension-${AppConstants.thumbnailToken}.$fileExtension';
  }

  static String getFileName({
    required String filePath,
  }) {
    return filePath
        .split(
          '/',
        )
        .last;
  }

  static double getFileSize({
    String? filePath,
    File? orFile,
  }) {
    try {
      var file = orFile ??
          File(
            filePath!,
          );

      int sizeInBytes = file.lengthSync();

      double sizeInMb = sizeInBytes / (1024 * 1024);

      return sizeInMb;
    } catch (_) {
      return 0;
    }
  }

  static String getThumbnailFilePath({
    required String filePath,
  }) {
    final fileExtension = filePath
        .split(
          '.',
        )
        .last;

    final extensionIndex = filePath.indexOf(
      fileExtension,
    );

    // -1 for . in extension
    final filePathWithoutExtension = filePath.substring(
      0,
      extensionIndex - 1,
    );

    return '$filePathWithoutExtension-${AppConstants.thumbnailToken}.$fileExtension';
  }

  static String getUniqueXFileName({
    required XFile srcFile,
  }) {
    final fileExtension = srcFile.path
        .split(
          '/',
        )
        .last
        .split(
          '.',
        )
        .last;

    final fileUuid = const Uuid().v4();

    return '$fileUuid.$fileExtension';
  }

  static Future<List<File>?> pickFiles({
    bool allowMultiple = false,
    FileType fileType = FileType.custom,
    List<String> allowedExtensions = const [],
  }) async {
    final result = await FilePicker.platform.pickFiles(
      type: fileType,
      allowedExtensions: allowedExtensions,
    );

    if (result != null) {
      if (allowMultiple) {
        return result.paths
            .map(
              (path) => File(
                path!,
              ),
            )
            .toList();
      }

      return [
        File(
          result.files.single.path!,
        ),
      ];
    }

    return null;
  }

  static Future<List<XFile>> pickXFiles({
    bool allowMultiple = false,
    FileType fileType = FileType.custom,
    List<String> allowedExtensions = const [],
  }) async {
    final filesResult = await AppFileUtils.pickFiles(
      allowedExtensions: allowedExtensions,
      allowMultiple: allowMultiple,
      fileType: fileType,
    );

    return filesResult
            ?.map(
              (file) => XFile(
                file.path,
              ),
            )
            .toList() ??
        [];
  }

  static Future<Uint8List?> getImageBytes({
    required String path,
    String? fallBackUrlPath,
  }) async {
    if (path.startsWith("asset") == true) {
      return AppImageVideoUtils.getAssetsBytesFor(
        path: path,
      );
    } else {
      try {
        var file = await DefaultCacheManager().getSingleFile(
          path,
        );

        return file.readAsBytes();
      } catch (e) {
        return AppImageVideoUtils.getAssetsBytesFor(
          path: fallBackUrlPath ?? '',
        );
      }
    }
  }

  static Future<FormData> convertXFileToFormData({
    required XFile xFile,
  }) async {
    FormData formData = FormData.fromMap(
      {
        'file': await MultipartFile.fromFile(
          xFile.path,
        ),
      },
    );

    return formData;
  }

  static Future<FormData> convertFileToFormData({
    required File file,
  }) async {
    FormData formData = FormData.fromMap(
      {
        'file': await MultipartFile.fromFile(
          file.path,
        ),
      },
    );

    return formData;
  }

  static Future<void> copyDirectory({
    required Directory source,
    required Directory destination,
    String? nameSuffix,
  }) async {
    final isExist = await source.exists();

    if (!isExist) {
      return;
    }

    await destination.create(
      recursive: true,
    );

    final files = source.list(
      recursive: false,
    );

    await for (var entity in files) {
      if (entity is Directory) {
        var newDirectory = Directory(
          path_helper.join(
            destination.absolute.path,
            path_helper.basename(
              entity.path,
            ),
          ),
        );

        await copyDirectory(
          source: entity.absolute,
          destination: newDirectory,
        );
      } else if (entity is File) {
        var newFileName = path_helper.basename(
          entity.path,
        );

        // Add the suffix to the file name if it's provided
        if (nameSuffix != null && !newFileName.contains(nameSuffix)) {
          newFileName = path_helper.setExtension(
            newFileName,
            nameSuffix +
                path_helper.extension(
                  newFileName,
                ),
          );

          await entity.copy(
            path_helper.join(
              destination.path,
              newFileName,
            ),
          );
        } else if (nameSuffix == null) {
          await entity.copy(
            path_helper.join(
              destination.path,
              newFileName,
            ),
          );
        }
      }
    }
  }

  static IconData getFileIcon({
    required String fileName,
  }) {
    final extension = fileName
        .split(
          '.',
        )
        .last;

    if (extension == AppDocsTypesEnum.pdf.extension) {
      return FontAwesomeIcons.filePdf;
    }

    if (extension == AppDocsTypesEnum.word.extension) {
      return FontAwesomeIcons.fileWord;
    }

    if (extension == AppDocsTypesEnum.excel.extension) {
      return FontAwesomeIcons.fileExcel;
    }

    if (extension == AppDocsTypesEnum.txt.extension) {
      return FontAwesomeIcons.fileLines;
    }

    if (extension == AppDocsTypesEnum.txt.extension) {
      return FontAwesomeIcons.fileLines;
    }

    return FontAwesomeIcons.file;
  }

  static Future<Uint8List> readRange(
    String filePath,
    int startByte,
    int length,
  ) async {
    var byteBuffer = Uint8List(
      length,
    );

    final file = File(
      filePath,
    );
    final randomAccessFile = await file.open();

    try {
      await randomAccessFile.setPosition(
        startByte,
      );

      byteBuffer = await randomAccessFile.read(
        length,
      );
    } catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );
    } finally {
      await randomAccessFile.close();
    }

    return byteBuffer;
  }
}

extension AppFileUtilsExtensions on String {
  Future<String> get toTempPath async => path_helper.join(
        await AppFileUtils.createDirectory(
          path_helper.join(
            AppFileUtils.appDirectoryPath,
            AppConstants.tempToken,
          ),
        ),
        this,
      );

  String get directory {
    final components = split(
      path_helper.separator,
    );

    if (components.isEmpty) {
      return '';
    }

    components.removeLast();

    return components.join(
      path_helper.separator,
    );
  }

  String get fileName => path_helper.basename(
        this,
      );

  String get fileNameWithoutExtension => path_helper.basenameWithoutExtension(
        this,
      );

  String get toPathAfterRestartApp {
    final iosCondition = Platform.isIOS &&
        contains(
          AppConstants.appToken,
        );

    if (iosCondition) {
      final appTokenIndex = indexOf(
            AppConstants.appToken,
          ) +
          1;

      final fileRealPath = substring(
        appTokenIndex + AppConstants.appToken.length,
      );

      return path_helper.join(
        AppFileUtils.appDirectoryPath,
        fileRealPath,
      );
    }

    return this;
  }

  String chunkPath({
    required int no,
  }) =>
      '${this}_${AppConstants.tempToken}_$no';

  Future<bool> get isFileExisted => AppFileUtils.exists(
        this,
      );

  Future<bool> get isAnyChunkExisted async {
    for (int i = 0; i <= AppConstants.maxChunksCount; i++) {
      final chunkFilePath = chunkPath(
        no: i,
      );

      final isChunkFileExisted = await chunkFilePath.isFileExisted;

      if (isChunkFileExisted) {
        return true;
      }
    }

    return false;
  }

  Future<bool> get isFileOrItsChunksExisted async {
    final isMainFileExisted = await isFileExisted;
    if (isMainFileExisted) {
      return true;
    }

    final isFileAnyChunkExisted = await isAnyChunkExisted;
    if (isFileAnyChunkExisted) {
      return true;
    }

    return false;
  }

  String get extension => split(
        '.',
      ).last;
}
