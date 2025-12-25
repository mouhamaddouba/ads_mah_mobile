import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'widgets/views/app_settings_privacy_and_policy_view.dart';
import 'widgets/views/app_settings_terms_and_conditions_view.dart';
import 'widgets/views/app_settings_who_are_we_view.dart';

class AppSettingsContent extends StatelessWidget {
  const AppSettingsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SingleChildScrollView(
      child: Column(
        // spacing: AppDimensions.height10,
        children: [
          // Login
          // AppSettingsLoginView(),

          // Profile
          // const AppSettingsProfileView().addMargin(
          //   bottom: AppDimensions.marginOrPadding10,
          // ),

          // My addresses
          // const AppSettingsMyAddressesView().addMargin(
          //   bottom: AppDimensions.marginOrPadding10,
          // ),

          // Favorites
          // const AppSettingsFavoritesView(),

          // Theme mode
          // const AppSettingsThemesView().addMargin(
          //   bottom: AppDimensions.marginOrPadding10,
          // ),

          // Languages
          // const AppSettingsLanguagesView().addMargin(
          //   bottom: AppDimensions.marginOrPadding10,
          // ),

          // Knowledge bases
          // const AppSettingsKnowledgeBasesView().addMargin(
          //   bottom: AppDimensions.marginOrPadding10,
          // ),

          // Contact us
          // const AppSettingsContactUsView().addMargin(
          //   bottom: AppDimensions.marginOrPadding10,
          // ),

          // About
          // const AppSettingsAboutView().addMargin(
          //   bottom: AppDimensions.marginOrPadding10,
          // ),

          // Who are we
          const AppSettingsWhoAreWeView().addMargin(
            bottom: AppDimensions.marginOrPadding10,
          ),

          // Privacy policy
          const AppSettingsPrivacyAndPolicyView().addMargin(
            bottom: AppDimensions.marginOrPadding10,
          ),

          // Terms and conditions
          const AppSettingsTermsAndConditionsView().addMargin(
            bottom: AppDimensions.marginOrPadding10,
          ),

          // Share
          // const AppSettingsShareView().addMargin(
          //   bottom: AppDimensions.marginOrPadding10,
          // ),

          // Logout
          // const AppSettingsLogoutView().addMargin(
          //   bottom: AppDimensions.marginOrPadding10,
          // ),

          // Space
          const Gap(
            AppDimensions.height16,
          ),
        ],
      ),
    );
  }
}