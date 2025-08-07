import 'package:ads_mah_mobile/app/global_widgets/app_add_note_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/product_details_note_hook.dart';
import '../../providers/product_details_controller_provider.dart';

class ProductDetailsNoteView extends HookConsumerWidget {
  const ProductDetailsNoteView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final noteTextEditingController = useProductDetailsNote(
    //   ref: ref,
    //   initialText: '',
    // );

    // return AppTextFieldWidget(
    //   textController: noteTextEditingController,
    //   minLines: 1,
    //   maxLines: 2,
    //   keyboardType: TextInputType.multiline,
    //   hintText: context.localization.orderNote,
    // );

    final notes = ref
        .read(
          productDetailsControllerProvider,
        )
        .notes;

    // Note
    return AppAddNoteWidget(
      initialValue: notes,
      onChange: (text) {
        final controller = ref.read(
          productDetailsControllerProvider.notifier,
        );
        controller.updateNote(
          value: text ?? '',
        );
      },
    );
  }
}
