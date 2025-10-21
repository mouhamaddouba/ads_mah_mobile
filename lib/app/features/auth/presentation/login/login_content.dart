import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'widgets/views/login_as_guest_view.dart';
import 'widgets/views/login_contact_us_view.dart';
import 'widgets/views/login_container_view.dart';
import 'widgets/views/login_logo_view.dart';
import 'widgets/views/login_register_view.dart';

class LoginContent extends StatelessWidget {
  const LoginContent({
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
          LoginLogoView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding30,
          ),

          // Container
          LoginContainerView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding30,
          ),

          // Register
          LoginRegisterView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Contact us
          // LoginContactUsView(),

          // Space
          // Gap(
          //   AppDimensions.marginOrPadding16,
          // ),

          // LoginAsGuest
          // LoginAsGuestView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding16,
          ),
        ],
      ),
    );
  }
}