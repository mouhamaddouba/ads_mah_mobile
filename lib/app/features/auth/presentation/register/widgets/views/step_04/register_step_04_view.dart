import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'register_step_04_navigation_view.dart';
import 'register_step_04_residence_location_view.dart';

class RegisterStep04View extends StatelessWidget {
  const RegisterStep04View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Residence location
        const RegisterStep04ResidenceLocationView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Tip
        AppTextWidget(
          context.localization.locationOfResidenceHelpsShowingRelativeAds,
          fontSize: AppDimensions.fontSize14,
          textColor: AppColors.yellow01,
          textAlign: TextAlign.center,
          fontWeight: FontWeight.w800,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        const RegisterStep04NavigationView(),
      ],
    );
  }
}