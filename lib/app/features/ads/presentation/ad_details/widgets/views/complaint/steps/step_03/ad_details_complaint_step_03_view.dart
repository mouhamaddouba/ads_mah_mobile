import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/widgets/views/complaint/steps/step_03/ad_details_complaint_step_03_additional_info_input_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'ad_details_complaint_step_03_navigation_view.dart';

class AdDetailsComplaintStep03View extends StatelessWidget {
  const AdDetailsComplaintStep03View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Last step title
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppTextWidget(
            context.localization.lastStep,
            fontWeight: FontWeight.w800,
            fontSize: AppDimensions.fontSize20,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Additional info input
        const AdDetailsComplaintStep03AdditionalInfoInputView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        const AdDetailsComplaintStep03NavigationView(),
      ],
    );
  }
}