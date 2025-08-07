import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:pro_image_editor/pro_image_editor.dart';

import '../../../../../core/values/app_colors.dart';
import '../../../../../core/values/app_dimensions.dart';
import '../../../../../core/values/app_strings.dart';
import '../../../../../global_widgets/app_bottom_sheet_template_widget.dart';
import '../../../../../global_widgets/app_icon_widget.dart';
import '../../../../../global_widgets/app_ripple_widget.dart';
import '../../../../../global_widgets/app_text_field_widget.dart';
import '../../../../../global_widgets/app_text_widget.dart';
import '../../providers/image_editor_controller_provider.dart';

class ImageEditorAppBarView extends HookConsumerWidget implements PreferredSizeWidget {
  final ProImageEditorState editor;
  final Stream<void> rebuildStream;

  const ImageEditorAppBarView({
    super.key,
    required this.editor,
    required this.rebuildStream,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppBar(
      automaticallyImplyLeading: false,
      foregroundColor: Colors.white,
      backgroundColor: Colors.black,
      actions: [
        // Close
        _getCloseButtonWidget(
          editor: editor,
          rebuildStream: rebuildStream,
        ),

        // Close
        _getCaptionEditorButtonWidget(
          context: context,
          ref: ref,
        ),

        // Close
        _getUndoButtonWidget(
          editor: editor,
          rebuildStream: rebuildStream,
        ),

        // Close
        _getRedoButtonWidget(
          editor: editor,
          rebuildStream: rebuildStream,
        ),

        // Close
        _getDoneButtonWidget(
          editor: editor,
          rebuildStream: rebuildStream,
        ),
      ],
    );
  }

  Widget _getCloseButtonWidget({
    required ProImageEditorState editor,
    required Stream<void> rebuildStream,
  }) {
    return StreamBuilder(
      stream: rebuildStream,
      builder: (
        BuildContext context,
        AsyncSnapshot snapshot,
      ) {
        return IconButton(
          tooltip: 'Cancel',
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.marginOrPadding08,
          ),
          icon: const Icon(
            Icons.close,
          ),
          onPressed: editor.closeEditor,
        );
      },
    );
  }

  Widget _getCaptionEditorButtonWidget({
    required BuildContext context,
    required WidgetRef ref,
    final Future<void> Function(
      String caption,
    )? onCaptionEditingComplete,
  }) {
    final caption = ref
        .read(
          imageEditorControllerProvider,
        )
        .caption;

    final captionState = useState<String>(
      caption,
    );

    return Expanded(
      child: AppRippleWidget(
        onTap: () async {
          await context.showAppModalBottomSheet(
            isScrollControlled: false,
            widget: AppBottomSheetTemplateWidget(
              maxHeight: AppDimensions.height700,
              header: Row(
                children: [
                  // Close
                  AppIconWidget(
                    iconData: Icons.close,
                    onTap: () {
                      context.pop();
                    },
                  ),

                  // Space
                  const SizedBox(
                    width: AppDimensions.marginOrPadding08,
                  ),

                  // Edit
                  Expanded(
                    child: AppTextWidget(
                      ' ${'${AppStrings.edit} ${AppStrings.caption}'}',
                    ),
                  ),

                  // Done
                  AppIconWidget(
                    iconData: Icons.done,
                    onTap: () async {
                      await onCaptionEditingComplete?.call(
                        captionState.value,
                      );

                      final controller = ref.read(
                        imageEditorControllerProvider.notifier,
                      );
                      controller.updateCaption(
                        value: caption,
                      );

                      context.pop();
                    },
                  ),
                ],
              ),
              content: AppTextFieldWidget(
                text: caption,
                maxLines: 3,
                maxLength: 100,
                onChanged: (
                  String text,
                ) {
                  captionState.value = text;
                },
              ),
            ),
          );
        },
        child: _buildCaptionDisplay(
          context: context,
          caption: captionState.value,
        ),
      ),
    );
  }

  Row _buildCaptionDisplay({
    required BuildContext context,
    required String caption,
  }) {
    return Row(
      children: [
        // Edit
        const AppIconWidget(
          iconData: Icons.edit_outlined,
          color: AppColors.white01,
        ),

        // Space
        const SizedBox(
          width: AppDimensions.marginOrPadding08,
        ),

        // Caption
        Expanded(
          child: AppTextWidget(
            caption,
          ),
        ),
      ],
    );
  }

  Widget _getUndoButtonWidget({
    required ProImageEditorState editor,
    required Stream<void> rebuildStream,
  }) {
    return StreamBuilder(
      stream: rebuildStream,
      builder: (_, __) {
        return IconButton(
          tooltip: 'Undo',
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.marginOrPadding08,
          ),
          icon: Icon(
            Icons.undo,
            color: editor.canUndo ? Colors.white : Colors.white.withAlpha(80),
          ),
          onPressed: editor.undoAction,
        );
      },
    );
  }

  Widget _getRedoButtonWidget({
    required ProImageEditorState editor,
    required Stream<void> rebuildStream,
  }) {
    return StreamBuilder(
      stream: rebuildStream,
      builder: (_, __) {
        return IconButton(
          tooltip: 'Redo',
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.marginOrPadding08,
          ),
          icon: Icon(
            Icons.redo,
            color: editor.canRedo ? Colors.white : Colors.white.withAlpha(80),
          ),
          onPressed: editor.redoAction,
        );
      },
    );
  }

  Widget _getDoneButtonWidget({
    required ProImageEditorState editor,
    required Stream<void> rebuildStream,
  }) {
    return StreamBuilder(
      stream: rebuildStream,
      builder: (_, __) {
        return IconButton(
          tooltip: 'Done',
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.marginOrPadding08,
          ),
          icon: const Icon(Icons.done),
          iconSize: AppDimensions.iconSize28,
          onPressed: editor.doneEditing,
        );
      },
    );
  }

  @override
  Size get preferredSize => Size(
        double.infinity,
        50.0,
      );
}
