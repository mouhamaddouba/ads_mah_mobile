import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/providers/register_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/widgets/views/register_steps_container_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/auth_register_step_enum.dart';
import 'widgets/views/register_contact_us_view.dart';
import 'widgets/views/register_steps_container_view.dart';
import 'widgets/views/register_login_view.dart';
import 'widgets/views/register_logo_view.dart';
import 'widgets/views/step_01/register_step_01_view.dart';
import 'widgets/views/register_step_order_and_description_view.dart';
import 'widgets/views/register_title_view.dart';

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

          // Title and step order
          RegisterTitleView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Step description
          RegisterStepDescriptionView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding30,
          ),

          // Steps container
          RegisterStepsContainerView(),

          // Space
          // Gap(
          //   AppDimensions.marginOrPadding30,
          // ),

          // Login
          // RegisterLoginView(),

          // Space
          // Gap(
          //   AppDimensions.marginOrPadding16,
          // ),

          // Contact us
          // RegisterContactUsView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding30,
          ),
        ],
      ),
    );
  }
}