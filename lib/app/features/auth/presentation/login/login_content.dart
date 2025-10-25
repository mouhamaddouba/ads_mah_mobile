import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import 'widgets/views/login_as_guest_view.dart';
import 'widgets/views/login_contact_us_view.dart';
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
        horizontal: AppDimensions.marginOrPadding16,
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
          const Gap(
            AppDimensions.marginOrPadding16,
          ),

          // TEMPORARY FOR TESTING to profile button
          AppButtonWidget(
            text: 'To profile for testing',
            isGradient: false,
            onPressed: () {
              context.goNamed(
                AppRouterEnum.profile.name,
              );
            },
          ),

          // Contact us
          // LoginContactUsView(),

          // Space
          // Gap(
          //   AppDimensions.marginOrPadding16,
          // ),

          // LoginAsGuest
          // LoginAsGuestView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
        ],
      ),
    );
  }
}