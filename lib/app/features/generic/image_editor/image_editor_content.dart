import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:pro_image_editor/pro_image_editor.dart';

import '../../../core/values/app_dimensions.dart';
import '../../../global_widgets/app_bottom_sheet_template_widget.dart';
import '../../../routing/app_router_keys.dart';
import 'core/utils/app_image_editor_utils.dart';
import 'providers/image_editor_controller_provider.dart';
import 'widgets/views/image_editor_app_bar_view.dart';

class ImageEditorContent extends ConsumerWidget {
  final File file;

  const ImageEditorContent({
    super.key,
    required this.file,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return ProImageEditor.file(
      file,
      callbacks: ProImageEditorCallbacks(
        onImageEditingComplete: (
          Uint8List bytes,
        ) async {
          final controller = ref.read(
            imageEditorControllerProvider.notifier,
          );
          controller.updateImageBytes(
            value: bytes,
          );

          final caption = ref
              .read(
                imageEditorControllerProvider,
              )
              .caption;

          context.pop(
            {
              AppRouterKeys.imageBytes: bytes,
              AppRouterKeys.caption: caption,
            },
          );
        },
        onCloseEditor: () async {
          // final state = ref.read(
          //   imageEditorControllerProvider,
          // );
          //
          // context.pop(
          //   {
          //     AppRouterKeys.imageBytes: state.imageBytes,
          //     AppRouterKeys.caption: state.caption,
          //   },
          // );
        },
      ),
      configs: ProImageEditorConfigs(
        stickerEditorConfigs: StickerEditorConfigs(
          enabled: true,
          buildStickers: (
            Function(
              Widget,
            ) setLayer,
            ScrollController scrollController,
          ) {
            return AppBottomSheetTemplateWidget(
              content: Padding(
                padding: const EdgeInsets.all(
                  AppDimensions.marginOrPadding08,
                ),
                child: Wrap(
                  spacing: AppDimensions.marginOrPadding08,
                  runSpacing: AppDimensions.marginOrPadding08,
                  children: [
                    ...ImageEditorUtils.buildStickerIcons(
                      setLayer,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        blurEditorConfigs: const BlurEditorConfigs(
          enabled: true,
        ),
        filterEditorConfigs: const FilterEditorConfigs(
          enabled: true,
        ),
        emojiEditorConfigs: const EmojiEditorConfigs(
          enabled: true,
        ),
        customWidgets: ImageEditorCustomWidgets(
          mainEditor: CustomWidgetsMainEditor(
            appBar: (
              ProImageEditorState editor,
              Stream<void> rebuildStream,
            ) {
              return ReactiveCustomAppbar(
                stream: rebuildStream,
                builder: (
                  BuildContext context,
                ) {
                  return ImageEditorAppBarView(
                    editor: editor,
                    rebuildStream: rebuildStream,
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
