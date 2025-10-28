import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'forgot_password_step_03_navigation_view.dart';
import 'forgot_password_step_03_password_confirm_view.dart';
import 'forgot_password_step_03_password_strength_view.dart';
import 'forgot_password_step_03_password_view.dart';

class ForgotPasswordStep03View extends StatelessWidget {
  const ForgotPasswordStep03View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: const [
        // Password
        ForgotPasswordStep05PasswordView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Password confirm
        ForgotPasswordStep05PasswordConfirmView(),

        // Password strength
        ForgotPasswordStep05PasswordStrengthView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        ForgotPasswordStep05NavigationView(),
      ],
    );
  }
}
