import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/text_sheet_text_hook.dart';
import '../../providers/text_sheet_controller_provider.dart';

class TextSheetNoteFieldView extends HookConsumerWidget {
  const TextSheetNoteFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final text = ref.watch(
      textSheetControllerProvider.select(
        (value) => value.text,
      ),
    );

    final textSheetTextEditingController = useTextSheetText(
      initialText: text,
      ref: ref,
    );

    final isEnabled = ref.watch(
      textSheetControllerProvider.select(
        (value) => value.isEnabled,
      ),
    );

    return AppTextFieldWidget(
      isEnabled: isEnabled,
      textController: textSheetTextEditingController,
      hintText: context.localization.typeHere,
      textAlign: TextAlign.start,
      text: text,
      maxLines: 4,
      minLines: 4,
    );
  }
}
