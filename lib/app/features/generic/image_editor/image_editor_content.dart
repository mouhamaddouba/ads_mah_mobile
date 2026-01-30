import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:pro_image_editor/pro_image_editor.dart';

import '../../../core/values/app_dimensions.dart';
import '../../../global_widgets/app_bottom_sheet_template_widget.dart';
import '../../../routing/app_router_keys.dart';
import 'core/utils/app_image_editor_utils.dart';
import 'providers/image_editor_controller_provider.dart';
import 'widgets/views/image_editor_app_bar_view.dart';

class ImageEditorContent extends HookConsumerWidget {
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
    final isClosed = useState(false);

    return ProImageEditor.file(
      file,
      callbacks: ProImageEditorCallbacks(
        onImageEditingComplete: (
          Uint8List bytes,
        ) async {
          if (isClosed.value) return;
          isClosed.value = true;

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

          if (context.mounted) {
            context.pop(
              {
                AppRouterKeys.imageBytes: bytes,
                AppRouterKeys.caption: caption,
              },
            );
          }
        },
        onCloseEditor: () async {
          if (isClosed.value) return;
          isClosed.value = true;

          final state = ref.read(
            imageEditorControllerProvider,
          );

          if (context.mounted) {
            context.pop(
              {
                AppRouterKeys.imageBytes: state.imageBytes,
                AppRouterKeys.caption: state.caption,
              },
            );
          }
        },
      ),
      configs: ProImageEditorConfigs(
        i18n: I18n(
          cancel: context.localization.cancel,
          undo: context.localization.undo,
          redo: context.localization.redo,
          done: context.localization.done,
          remove: context.localization.remove,
          doneLoadingMsg: context.localization.doneLoadingMsg,
          various: I18nVarious(
            loadingDialogMsg: context.localization.loadingDialogMsg,
            closeEditorWarningTitle: context.localization.closeEditorWarningTitle,
            closeEditorWarningMessage: context.localization.closeEditorWarningMessage,
            closeEditorWarningConfirmBtn: context.localization.closeEditorWarningConfirmBtn,
            closeEditorWarningCancelBtn: context.localization.closeEditorWarningCancelBtn,
          ),
          paintEditor: I18nPaintingEditor(
            bottomNavigationBarText: context.localization.paint,
            freestyle: context.localization.freestyle,
            arrow: context.localization.arrow,
            line: context.localization.line,
            rectangle: context.localization.rectangle,
            circle: context.localization.circle,
            dashLine: context.localization.dashLine,
            lineWidth: context.localization.lineWidth,
            toggleFill: context.localization.toggleFill,
            undo: context.localization.undo,
            redo: context.localization.redo,
            done: context.localization.done,
            back: context.localization.back,
          ),
          cropRotateEditor: I18nCropRotateEditor(
            bottomNavigationBarText: context.localization.cropRotate,
            rotate: context.localization.rotate,
            ratio: context.localization.ratio,
            back: context.localization.back,
            done: context.localization.done,
            // aspectRatioFree: context.localization.aspectRatioFree,
            // aspectRatioOriginal: context.localization.aspectRatioOriginal,
            // aspectRatioCustom: context.localization.aspectRatioCustom,
          ),
          filterEditor: I18nFilterEditor(
            bottomNavigationBarText: context.localization.filters,
            back: context.localization.back,
            done: context.localization.done,
          ),
          blurEditor: I18nBlurEditor(
            bottomNavigationBarText: context.localization.blur,
            back: context.localization.back,
            done: context.localization.done,
          ),
          emojiEditor: I18nEmojiEditor(
            bottomNavigationBarText: context.localization.emojis,
          ),
          stickerEditor: I18nStickerEditor(
            bottomNavigationBarText: context.localization.stickers,
          ),
        ),
        textEditorConfigs: const TextEditorConfigs(
          enabled: false,
        ),
        stickerEditorConfigs: StickerEditorConfigs(
          enabled: true,
          buildStickers: (
            void Function(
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
