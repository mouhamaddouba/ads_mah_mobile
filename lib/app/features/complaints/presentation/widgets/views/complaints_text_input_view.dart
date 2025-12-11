import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/constants/complaints_constants.dart';
import '../../hooks/complaints_text_hook.dart';
import '../../providers/complaints_controller_provider.dart';

class ComplaintsTextInputView extends HookConsumerWidget {
  const ComplaintsTextInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final text = ref.watch(
      complaintsControllerProvider.select(
        (value) => value.text,
      ),
    );

    final isSubmittingComplaint = ref.watch(
      complaintsControllerProvider.select(
        (value) => value.isSubmittingComplaint,
      ),
    );

    final isTextValid = ref.watch(
      complaintsControllerProvider.select(
        (value) => value.isTextValid,
      ),
    );

    final complaintsTextTextEditingController = useComplaintsText(
      ref: ref,
      initialText: text,
    );

    final isComplaintAdditionalInfoEmpty = complaintsTextTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.additionalInfo,
      valueWidget: AppTextFieldWidget(
        isEnabled: !isSubmittingComplaint,
        text: text,
        textController: complaintsTextTextEditingController,
        maxLength: ComplaintsConstants.textMaxLength,
        minLines: 5,
        maxLines: 5,
        keyboardType: TextInputType.multiline,
        textAlign: TextAlign.start,
        prefixIconData: Icons.description_rounded,
        hintText: context.localization.provideUsWithMoreDetailsToHelpUsSolveTheProblemTheBestWay,
      ),
      description: isComplaintAdditionalInfoEmpty
          ? null
          : isTextValid
              ? null
              : context.localization.invalidInfo,
      descriptionColor: context.theme.colorScheme.error,
      isRequired: true,
    );
  }
}