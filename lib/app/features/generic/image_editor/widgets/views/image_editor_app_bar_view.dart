import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:pro_image_editor/pro_image_editor.dart';

import '../../../../../core/values/app_dimensions.dart';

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

        // Space
        const Spacer(),

        // Undo
        _getUndoButtonWidget(
          editor: editor,
          rebuildStream: rebuildStream,
        ),

        // Redo
        _getRedoButtonWidget(
          editor: editor,
          rebuildStream: rebuildStream,
        ),

        // Done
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
          tooltip: context.localization.cancel,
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

  Widget _getUndoButtonWidget({
    required ProImageEditorState editor,
    required Stream<void> rebuildStream,
  }) {
    return StreamBuilder(
      stream: rebuildStream,
      builder: (context, __) {
        return IconButton(
          tooltip: context.localization.undo,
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
      builder: (context, __) {
        return IconButton(
          tooltip: context.localization.redo,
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
      builder: (context, __) {
        return IconButton(
          tooltip: context.localization.done,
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
