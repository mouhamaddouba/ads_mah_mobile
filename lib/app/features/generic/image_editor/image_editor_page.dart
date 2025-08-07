import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/utils/app_function_utils.dart';
import 'image_editor_content.dart';
import 'providers/image_editor_controller_provider.dart';

class ImageEditorPage extends ConsumerStatefulWidget {
  final File file;
  final String caption;

  const ImageEditorPage({
    super.key,
    required this.file,
    required this.caption,
  });

  @override
  ConsumerState<ImageEditorPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends ConsumerState<ImageEditorPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          imageEditorControllerProvider.notifier,
        );

        controller.afterViewReady(
          imageBytes: widget.file.readAsBytesSync(),
          caption: widget.caption,
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return ImageEditorContent(
      file: widget.file,
    );
  }
}
