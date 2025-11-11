import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../../core/log/app_log_utils.dart';
import '../../../../../core/values/app_dimensions.dart';
import '../../../../../core/values/constants/app_assets.dart';
import '../../../../../routing/app_router_keys.dart';
import '../../../../../routing/app_router_routes.dart';
import '../../../../../routing/app_router_utils.dart';

abstract class ImageEditorUtils {
  // Original, had a little bug where it doesn't show the edit
  static Future<XFile> imageEditor({
    required XFile file,
  }) async {
    final originalFile = File(
      file.path,
    );

    if (!await originalFile.exists()) {
      AppLogUtils.debugLog(
        message: 'Attempted to crop a non-existing image',
      );

      return file;
    }

    try {
      final result = await AppRouterUtils.router.pushNamed(
        AppRouterEnum.imageEditor.name,
        extra: {
          AppRouterKeys.file: originalFile,
          AppRouterKeys.caption: '',
        },
      );

      if (result != null && result is Map<String, dynamic>) {
        final imageBytes = result[AppRouterKeys.imageBytes] as Uint8List;
        final caption = result[AppRouterKeys.caption] as String;

        await originalFile.writeAsBytes(
          imageBytes,
        );

        return XFile(
          originalFile.path,
        );
      }

      return file;
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        exception: exception,
        message: 'Error occurred during image cropping',
        stackTrace: stackTrace,
      );

      return file;
    }
  }

  // Intended for fixing a bug, imageEditor is the original above
  static Future<XFile> imageEditorWithNewPath({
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
        AppRouterEnum.imageEditor.name,
        extra: {
          AppRouterKeys.file: originalFile,
          AppRouterKeys.caption: '',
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
        message: 'Error occurred during image cropping',
        stackTrace: stackTrace,
      );
      return file;
    }
  }

  static List<Widget> buildStickerIcons(
    Function(
      Widget,
    ) setLayer,
  ) {
    return [
      getClickableStickers(
        setLayer: setLayer,
        asset: AppAssets.facebook,
      ),
      getClickableStickers(
        setLayer: setLayer,
        asset: AppAssets.youtube,
      ),
      getClickableStickers(
        setLayer: setLayer,
        asset: AppAssets.whatsapp,
      ),
      getClickableStickers(
        setLayer: setLayer,
        asset: AppAssets.telegram,
      ),
    ];
  }

  static GestureDetector getClickableStickers({
    required Function(
      Widget,
    ) setLayer,
    required String asset,
  }) {
    Widget widget = Padding(
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding08,
      ),
      child: ClipRRect(
        child: Image.asset(
          asset,
          width: AppDimensions.iconSize40,
          height: AppDimensions.iconSize40,
          fit: BoxFit.cover,
        ),
      ),
    );

    return GestureDetector(
      onTap: () => setLayer(
        widget,
      ),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: widget,
      ),
    );
  }
}