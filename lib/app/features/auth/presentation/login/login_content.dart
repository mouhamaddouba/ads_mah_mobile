import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'widgets/views/login_browse_as_guest_view.dart';
import 'widgets/views/login_container_view.dart';
import 'widgets/views/login_logo_view.dart';
import 'widgets/views/login_register_view.dart';
import 'widgets/views/login_title_view.dart';

class LoginContent extends StatelessWidget {
  const LoginContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppDimensions.marginOrPadding24,
      ),
      child: ListView(
        children: [
          // Space
          const Gap(
            AppDimensions.spaceAboveLogoInAuthPages,
          ),

          // Logo
          const LoginLogoView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding30,
          ),

          // Title
          const LoginTitleView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding30,
          ),

          // Container
          const LoginContainerView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding30,
          ),

          // Register
          const LoginRegisterView(),

          // Space
          const AppDividerWidget(
            top: AppDimensions.marginOrPadding30,
            bottom: AppDimensions.marginOrPadding30,
            indent: AppDimensions.marginOrPadding30,
            endIndent: AppDimensions.marginOrPadding30,
          ),

          // Browse as guest
          const LoginBrowseAsGuestView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding30,
          ),

          // Space
          // const Gap(
          //   AppDimensions.marginOrPadding16,
          // ),

          // Contact us
          // LoginContactUsView(),

          // Space
          // Gap(
          //   AppDimensions.marginOrPadding16,
          // ),

          // LoginAsGuest
          // LoginAsGuestView(),

          // Space
          // const Gap(
          //   AppDimensions.marginOrPadding16,
          // ),
        ],
      ),
    );
  }
}