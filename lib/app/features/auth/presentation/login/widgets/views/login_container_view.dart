import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'login_fields_view.dart';
import 'login_forgot_password_view.dart';
import 'login_register_view.dart';
import 'login_submit_view.dart';

class LoginContainerView extends StatelessWidget {
  const LoginContainerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Fields
        const LoginFieldsView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // const Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: [
        //     // Create account
        //     LoginRegisterView(),
        //
        //     // Forgot password
        //     LoginForgotPasswordView(),
        //   ],
        // ),

        // Forgot password
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: LoginForgotPasswordView(),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Submit view
        const LoginSubmitView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Create account
        LoginRegisterView(),
      ],
    );
  }
}