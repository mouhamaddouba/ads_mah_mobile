import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/routing/profile_routing.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/widgets/profile_section_card_widget.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/widgets/views/profile_image_and_name_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import 'providers/profile_controller_provider.dart';
import 'widgets/views/info/general/profile_general_info_image_view.dart';
import 'widgets/views/info/general/profile_general_info_view.dart';
import 'widgets/views/profile_settings_view.dart';
import 'widgets/views/profile_submit_view.dart';

class ProfileContent extends ConsumerWidget {
  const ProfileContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final user = ref.watch(
      profileControllerProvider.select(
        (value) => value.user,
      ),
    );

    final appAssets = ref.read(
      appAssetsProvider,
    );

    return Scaffold(
      backgroundColor: context.backgroundForSplashAndAuthPages,
      body: ListView(
        padding: EdgeInsetsDirectional.all(
          AppDimensions.marginOrPadding24,
        ),
        children: [
          // Image and name
          const ProfileImageAndNameView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Classified ads
          ProfileSectionCardWidget(
            imagePath: appAssets.classifiedAds,
            title: context.localization.classifiedAds,
            subTitle: context.localization.manageYourClassifiedAds,
            onTap: () {},
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Settings
          ProfileSectionCardWidget(
            imagePath: appAssets.settings,
            title: context.localization.settings,
            subTitle: context.localization.completeAndEditYourSettingsAndPreferences,
            onTap: () {
              context.profileToSettings();
            },
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Connection and security
          ProfileSectionCardWidget(
            imagePath: appAssets.connectionAndSecurity,
            title: context.localization.connectionAndSecurity,
            subTitle: context.localization.protectYourAccountAndReviewSecurityLevel,
            onTap: () {},
          ),
        ],

        // SingleChildScrollView:
        // child: Column(
        //   children: [
        // General info
        // if (user != null) ProfileGeneralInfoView(),

        // Space
        // if (user != null)
        //   Gap(
        //     AppDimensions.marginOrPadding16,
        //   ),
        // Space

        // ],
        // ),
      ),
    );
  }
}