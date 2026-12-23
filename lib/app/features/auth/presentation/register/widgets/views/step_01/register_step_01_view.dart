import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'register_step_01_email_view.dart';
import 'register_step_01_navigation_view.dart';

class RegisterStep01View extends StatelessWidget {
  const RegisterStep01View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: const [
        // Email address
        RegisterStep01EmailView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        RegisterStep01NavigationView(),
      ],
    );
  }
}
