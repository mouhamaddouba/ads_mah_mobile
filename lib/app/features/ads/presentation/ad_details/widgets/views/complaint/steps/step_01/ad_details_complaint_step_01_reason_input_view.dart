import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/providers/ad_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../core/values/enums/ad_complaint_reason_enum.dart';

class AdDetailsComplaintStep01ReasonInputView extends ConsumerWidget {
  const AdDetailsComplaintStep01ReasonInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final complaintReason = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.complaintReason,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.reason,
      valueWidget: AppCustomDropDownWidget<AdComplaintReasonEnum>(
        // isEditingMode: ,
        values: AdComplaintReasonEnum.values,
        value: complaintReason,
        valuesTitles: [
          context.localization.mistakeInThisAd,
        ],
        onChanged: (
          AdComplaintReasonEnum value,
        ) {
          final controller = ref.read(
            adDetailsControllerProvider.notifier,
          );
          controller.updateComplaintReason(
            complaintReason: value,
          );
        },
      ),
      // description: ,
      // descriptionColor: AppColors.blue01,
      isRequired: true,
    );
  }
}