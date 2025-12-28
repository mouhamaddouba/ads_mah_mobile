import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'widgets/views/forgot_password_logo_view.dart';
import 'widgets/views/forgot_password_step_description_view.dart';
import 'widgets/views/forgot_password_steps_container_view.dart';

class ForgotPasswordContent extends StatelessWidget {
  const ForgotPasswordContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppDimensions.marginOrPadding24,
      ),
      child: ListView(
        children: [
          // Space
          const Gap(
            AppDimensions.spaceAboveLogoInAuthPages,
          ),

          // Logo
          const ForgotPasswordLogoView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding50,
          ),

          // Step description
          const ForgotPasswordStepDescriptionView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding30,
          ),

          // Steps container
          const ForgotPasswordStepsContainerView(),

          // Space
          // Gap(
          //   AppDimensions.marginOrPadding50,
          // ),

          // Contact us
          // ForgotPasswordContactUsView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
        ],
      ),
    );
  }
}