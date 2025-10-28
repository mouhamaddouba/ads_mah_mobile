import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'forgot_password_step_04_navigation_view.dart';
import 'forgot_password_step_04_succses_tip_view.dart';

class ForgotPasswordStep04View extends StatelessWidget {
  const ForgotPasswordStep04View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: const [
        // Your password has been reset successfully
        ForgotPasswordStep04SuccsesTipView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation - Next
        ForgotPasswordStep04NavigationView(),
      ],
    );
  }
}
