import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'widgets/views/confirm_account_contact_us_view.dart';
import 'widgets/views/confirm_account_container_view.dart';
import 'widgets/views/confirm_account_logo_view.dart';

class ConfirmAccountContent extends StatelessWidget {
  const ConfirmAccountContent({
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
          ConfirmAccountLogoView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding50,
          ),

          // Fields
          ConfirmAccountContainerView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding50,
          ),

          // Contact us
          ConfirmAccountContactUsView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding16,
          ),
        ],
      ),
    );
  }
}
