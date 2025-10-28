import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'login_email_field_view.dart';
import 'login_password_field_view.dart';

class LoginFieldsView extends StatelessWidget {
  const LoginFieldsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        // Email
        LoginEmailFieldView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Password
        LoginPasswordFieldView(),
      ],
    );
  }
}