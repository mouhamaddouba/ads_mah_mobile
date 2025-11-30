import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/constants/ads_constants.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/providers/ad_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../hooks/ad_details_complaint_additional_info_hook.dart';

class AdDetailsComplaintStep03AdditionalInfoInputView extends HookConsumerWidget {
  const AdDetailsComplaintStep03AdditionalInfoInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final complaintAdditionalInfo = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.complaintAdditionalInfo,
      ),
    );

    final complaintAdditionalInfoTextEditingController = useAdDetailsComplaintAdditionalInfo(
      ref: ref,
      initialText: complaintAdditionalInfo,
    );

    final isComplaintAdditionalInfoValid = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isComplaintAdditionalInfoValid,
      ),
    );

    final isComplaintAdditionalInfoEmpty = complaintAdditionalInfoTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.additionalInfo,
      valueWidget: AppTextFieldWidget(
        text: complaintAdditionalInfo,
        textController: complaintAdditionalInfoTextEditingController,
        maxLength: AdsConstants.adComplaintAdditionalInfoMaxLength,
        minLines: 5,
        maxLines: 5,
        keyboardType: TextInputType.multiline,
        textAlign: TextAlign.start,
        prefixIconData: Icons.description_rounded,
        hintText: context.localization.provideUsWithMoreDetailsToHelpUsSolveTheProblemTheBestWay,
      ),
      description: isComplaintAdditionalInfoEmpty
          ? null
          : isComplaintAdditionalInfoValid
              ? null
              : context.localization.invalidInfo,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}