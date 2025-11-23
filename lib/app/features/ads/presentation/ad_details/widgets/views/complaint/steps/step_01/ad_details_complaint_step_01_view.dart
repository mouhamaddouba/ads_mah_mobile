import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'ad_details_complaint_step_01_navigation_view.dart';
import 'ad_details_complaint_step_01_reason_input_view.dart';

class AdDetailsComplaintStep01View extends StatelessWidget {
  const AdDetailsComplaintStep01View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Choose a reason title
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppTextWidget(
            context.localization.chooseAReason,
            fontWeight: FontWeight.w800,
            fontSize: AppDimensions.fontSize20,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Reason input
        const AdDetailsComplaintStep01ReasonInputView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        const AdDetailsComplaintStep01NavigationView(),
      ],
    );
  }
}