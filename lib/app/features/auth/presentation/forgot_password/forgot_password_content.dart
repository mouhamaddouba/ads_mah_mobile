import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'widgets/views/forgot_password_contact_us_view.dart';
import 'widgets/views/forgot_password_container_view.dart';
import 'widgets/views/forgot_password_logo_view.dart';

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
        horizontal: AppDimensions.marginOrPadding16,
      ),
      child: ListView(
        children: [
          // Logo
          ForgotPasswordLogoView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding50,
          ),

          // Container
          ForgotPasswordContainerView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding50,
          ),

          // Contact us
          ForgotPasswordContactUsView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding16,
          ),
        ],
      ),
    );
  }
}
