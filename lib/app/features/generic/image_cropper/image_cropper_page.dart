import 'dart:io';

import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/utils/app_function_utils.dart';
import 'image_cropper_content.dart';
import 'providers/image_cropper_controller_provider.dart';

class ImageCropperPage extends ConsumerStatefulWidget {
  final File file;

  const ImageCropperPage({
    super.key,
    required this.file,
  });

  @override
  ConsumerState<ImageCropperPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends ConsumerState<ImageCropperPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          imageCropperControllerProvider.notifier,
        );
        controller.afterViewReady(
          file: widget.file,
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (
        bool didPop,
        Object? result,
      ) async {
        if (!didPop) {
          final controller = ref.read(
            imageCropperControllerProvider.notifier,
          );
          controller.crop();
        }
      },
      child: AppBasePage(
        // appBar: const ImageCropperAppBarView(),
        content: const ImageCropperContent(),
        withAppBarHorizontalPadding: false,
        withHorizontalPadding: false,
        overlapSystemBars: false,
        withAppBarVerticalPadding: false,
        backgroundColor: context.backgroundForSplashAndAuthPages,
        statusBarColor: context.backgroundForSplashAndAuthPages,
      ),
    );
  }
}