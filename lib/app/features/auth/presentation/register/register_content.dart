import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'widgets/views/register_contact_us_view.dart';
import 'widgets/views/register_container_view.dart';
import 'widgets/views/register_login_view.dart';
import 'widgets/views/register_logo_view.dart';

class RegisterContent extends StatelessWidget {
  const RegisterContent({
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
          // Logo
          RegisterLogoView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding30,
          ),

          // Fields
          RegisterContainerView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding30,
          ),

          // Login
          RegisterLoginView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Contact us
          RegisterContactUsView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding30,
          ),
        ],
      ),
    );
  }
}
