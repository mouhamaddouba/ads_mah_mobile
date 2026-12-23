import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'register_step_05_navigation_view.dart';
import 'register_step_05_password_confirm_view.dart';
import 'register_step_05_password_strength_view.dart';
import 'register_step_05_password_view.dart';

class RegisterStep05View extends StatelessWidget {
  const RegisterStep05View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: const [
        // Password
        RegisterStep05PasswordView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Password confirm
        RegisterStep05PasswordConfirmView(),

        // Password strength
        RegisterStep05PasswordStrengthView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        RegisterStep05NavigationView(),
      ],
    );
  }
}
