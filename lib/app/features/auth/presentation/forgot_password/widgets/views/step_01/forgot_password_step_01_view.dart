import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'forgot_password_step_01_email_view.dart';
import 'forgot_password_step_01_navigation_view.dart';

class ForgotPasswordStep01View extends StatelessWidget {
  const ForgotPasswordStep01View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: const [
        // Email
        ForgotPasswordStep01EmailView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        ForgotPasswordStep01NavigationView(),
      ],
    );
  }
}
