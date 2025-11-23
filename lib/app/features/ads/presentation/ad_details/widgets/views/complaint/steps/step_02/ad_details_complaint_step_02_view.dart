import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/widgets/views/complaint/steps/step_02/ad_details_complaint_step_02_specific_reason_input_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'ad_details_complaint_step_02_navigation_view.dart';

class AdDetailsComplaintStep02View extends StatelessWidget {
  const AdDetailsComplaintStep02View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Choose a more specific reason title
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppTextWidget(
            context.localization.chooseAMoreSpecificReason,
            fontWeight: FontWeight.w800,
            fontSize: AppDimensions.fontSize20,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Specific reason input
        const AdDetailsComplaintStep02SpecificReasonInputView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        const AdDetailsComplaintStep02NavigationView(),
      ],
    );
  }
}