import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/app_settings/presentation/widgets/views/app_settings_my_addresses_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'widgets/views/app_settings_about_view.dart';
import 'widgets/views/app_settings_contact_us_view.dart';
import 'widgets/views/app_settings_favorites_view.dart';
import 'widgets/views/app_settings_knowledge_bases_view.dart';
import 'widgets/views/app_settings_languages_view.dart';
import 'widgets/views/app_settings_login_view.dart';
import 'widgets/views/app_settings_logout_view.dart';
import 'widgets/views/app_settings_privacy_and_policy_view.dart';
import 'widgets/views/app_settings_profile_view.dart';
import 'widgets/views/app_settings_share_view.dart';
import 'widgets/views/app_settings_terms_and_conditions_view.dart';
import 'widgets/views/app_settings_themes_view.dart';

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
          AppSettingsLoginView().addMargin(
            bottom: AppDimensions.marginOrPadding10,
          ),

          // Profile
          const AppSettingsProfileView().addMargin(
            bottom: AppDimensions.marginOrPadding10,
          ),

          // My addresses
          const AppSettingsMyAddressesView().addMargin(
            bottom: AppDimensions.marginOrPadding10,
          ),

          // Favorites
          const AppSettingsFavoritesView(),

          // Theme mode
          const AppSettingsThemesView().addMargin(
            bottom: AppDimensions.marginOrPadding10,
          ),

          //Languages
          const AppSettingsLanguagesView().addMargin(
            bottom: AppDimensions.marginOrPadding10,
          ),

          // Knowledge bases
          const AppSettingsKnowledgeBasesView().addMargin(
            bottom: AppDimensions.marginOrPadding10,
          ),

          // Contact us
          const AppSettingsContactUsView().addMargin(
            bottom: AppDimensions.marginOrPadding10,
          ),

          // About
          const AppSettingsAboutView().addMargin(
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
          const AppSettingsShareView().addMargin(
            bottom: AppDimensions.marginOrPadding10,
          ),

          // Logout
          const AppSettingsLogoutView().addMargin(
            bottom: AppDimensions.marginOrPadding10,
          ),

          // Space
          const Gap(
            AppDimensions.height16,
          ),
        ],
      ),
    );
  }
}
