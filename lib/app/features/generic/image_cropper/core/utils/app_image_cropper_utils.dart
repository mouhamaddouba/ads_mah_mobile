import 'dart:io';
import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../../core/log/app_log_utils.dart';
import '../../../../../routing/app_router_keys.dart';
import '../../../../../routing/app_router_routes.dart';
import '../../../../../routing/app_router_utils.dart';

abstract class ImageCropperUtils {
  static Future<XFile> imageCropper({
    required XFile file,
  }) async {
    final originalFile = File(
      file.path,
    );

    if (!await originalFile.exists()) {
      return file;
    }

    try {
      final result = await AppRouterUtils.router.pushNamed(
        AppRouterEnum.imageCropper.name,
        extra: {
          AppRouterKeys.file: originalFile,
        },
      );

      if (result != null && result is Map<String, dynamic>) {
        final imageBytes = result[AppRouterKeys.imageBytes] as Uint8List;
        final tempDir = await getTemporaryDirectory();
        final newPath = '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';
        final newFile = await File(
          newPath,
        ).writeAsBytes(
          imageBytes,
        );

        return XFile(
          newFile.path,
        );
      }

      return file;
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        exception: exception,
        message: 'Image cropper error',
        stackTrace: stackTrace,
      );
      return file;
    }
  }
}