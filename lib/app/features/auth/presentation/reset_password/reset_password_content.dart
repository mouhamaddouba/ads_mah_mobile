import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'widgets/views/reset_password_contact_us_view.dart';
import 'widgets/views/reset_password_container_view.dart';
import 'widgets/views/reset_password_login_view.dart';
import 'widgets/views/reset_password_logo_view.dart';
import 'widgets/views/reset_password_timer_view.dart';

class ResetPasswordContent extends StatelessWidget {
  const ResetPasswordContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
      ),
      child: ListView(
        children: const [
          // Space
          Gap(
            AppDimensions.spaceAboveLogoInAuthPages,
          ),

          // Logo
          ResetPasswordLogoView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding50,
          ),

          // Timer
          ResetPasswordTimerView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding30,
          ),

          // Fields
          ResetPasswordContainerView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding16,
          ),

          ResetPasswordLoginView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Contact us
          ResetPasswordContactUsView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding16,
          ),
        ],
      ),
    );
  }
}
