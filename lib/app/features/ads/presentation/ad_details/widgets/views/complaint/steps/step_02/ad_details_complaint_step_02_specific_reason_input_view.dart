import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/providers/ad_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../core/values/enums/ad_complaint_specific_reason_enum.dart';

class AdDetailsComplaintStep02SpecificReasonInputView extends ConsumerWidget {
  const AdDetailsComplaintStep02SpecificReasonInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final complaintSpecificReason = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.complaintSpecificReason,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.reason,
      valueWidget: AppCustomDropDownWidget<AdComplaintSpecificReasonEnum>(
        // isEditingMode: ,
        values: AdComplaintSpecificReasonEnum.values,
        value: complaintSpecificReason,
        valuesTitles: [
          context.localization.illegalProduct,
        ],
        onChanged: (
          AdComplaintSpecificReasonEnum value,
        ) {
          final controller = ref.read(
            adDetailsControllerProvider.notifier,
          );
          controller.updateComplaintSpecificReason(
            complaintSpecificReason: value,
          );
        },
      ),
      description: switch (complaintSpecificReason) {
        AdComplaintSpecificReasonEnum.illegalProduct =>
          context.localization.thisAdViolatesTheCountrysLaw,
      },
      descriptionColor: AppColors.blue01,
      isRequired: true,
    );
  }
}