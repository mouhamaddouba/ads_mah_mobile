import 'dart:async';

import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../app_platform_utils.dart';
import 'app_file_utils.dart';
import 'app_image_video_utils.dart';

abstract class AppMediaUtils {
  static Future<List<XFile>> pickImagesFromGallery({
    bool withCropping = true,
    double? maxWidth,
    double? maxHeight,
    int? quality,
  }) async {
    if (AppPlatformUtils.isPlatformWindows || AppPlatformUtils.isPlatformMacOS) {
      return await AppImageVideoUtils.pickImagesFromGalleryForDesktop(
        allowMultiple: true,
        withCropping: withCropping,
      );
    }

    return AppImageVideoUtils.pickImagesFromGallery(
      allowMultiple: true,
      withCropping: withCropping,
      maxWidth: maxWidth,
      maxHeight: maxHeight,
      quality: quality,
    );
  }

  static Future<List<XFile>> pickImagesFromCamera({
    bool withCropping = true,
    double? maxWidth,
    double? maxHeight,
    int? quality,
  }) async {
    if (AppPlatformUtils.isPlatformWindows || AppPlatformUtils.isPlatformMacOS) {
      return await AppImageVideoUtils.pickImagesFromGalleryForDesktop(
        allowMultiple: true,
        withCropping: withCropping,
      );
    }

    return await AppImageVideoUtils.pickImagesFromCamera(
      withCropping: withCropping,
      maxWidth: maxWidth,
      maxHeight: maxHeight,
      quality: quality,
    );
  }

  static Future<List<XFile>> pickVideosFromGallery() async {
    if (AppPlatformUtils.isPlatformWindows || AppPlatformUtils.isPlatformMacOS) {
      return await AppFileUtils.pickXFiles(
        allowMultiple: true,
        allowedExtensions: AppFileUtils.videosTypes,
      );
    }

    return AppImageVideoUtils.pickVideosFromGallery();
  }

  static Future<List<XFile>> pickVideosFromCamera() async {
    if (AppPlatformUtils.isPlatformWindows || AppPlatformUtils.isPlatformMacOS) {
      return await AppFileUtils.pickXFiles(
        allowMultiple: true,
        allowedExtensions: AppFileUtils.videosTypes,
      );
    }

    return AppImageVideoUtils.pickVideosFromCamera();
  }

  static Future<List<XFile>> pickAudiosFromFiles() async {
    final result = await AppFileUtils.pickXFiles(
      allowMultiple: true,
      allowedExtensions: AppFileUtils.audiosTypes,
    );

    return result;
  }

  static Future<List<XFile>> pickAudiosFromRecorder() async {
    // Define the required permissions
    List<Permission> permissionsToRequest = [
      Permission.microphone,
    ];

    // AppPlatformUtils.isPlatformAndroid
    //     ? permissionsToRequest.addAll(
    //         {
    //           Permission.storage,
    //           Permission.audio,
    //         },
    //       )
    //     : null;
    //
    // PermissionStatus permissionStatus = await PermissionUtils.requestPermissions(
    //   permissionsToRequest,
    // );
    //
    // // Check if any of the permissions were denied
    // if (!permissionStatus.isGranted) {
    //   return Left(
    //     Failure(
    //       message: AppStrings.permissionsDenied.tr,
    //     ),
    //   );
    // }
    //
    // final result = await Get.toNamed(
    //   AppRoutes.audioRecorder,
    // );
    //
    // // Check if the user canceled the audio recording or if recordPath is null
    // final filePath = result?['recordPath'];
    //
    // if (filePath == null) {
    //   AppLogUtils.debugLog(
    //     message: 'noFileSelectedErrorMessage',
    //   );
    // }
    //
    // return [
    //   XFile(
    //     filePath,
    //   ),
    // ];

    return [];
  }

  static Future<List<XFile>> pickDocsFromFiles() async {
    final result = await AppFileUtils.pickXFiles(
      allowMultiple: true,
      allowedExtensions: AppFileUtils.docsTypes,
    );

    return result;
  }
}
