import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/providers/profile_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/routing/profile_routing.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/widgets/profile_section_card_widget.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/widgets/views/profile_image_and_name_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProfileContent extends ConsumerWidget {
  const ProfileContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    final isLoading = ref.watch(
      profileControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final isLoggingOut = ref.watch(
      profileControllerProvider.select(
        (value) => value.isLoggingOut,
      ),
    );

    final user = ref.watch(
      profileControllerProvider.select(
        (value) => value.user,
      ),
    );

    // Loading
    if (isLoading) {
      return const Center(
        child: AppProgressWidget(),
      );
    }

    // No user
    if (user == null) {
      return const SizedBox.shrink();
    }

    return ListView(
      padding: EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding24,
      ),
      children: [
        // Image and name
        AppContainerWidget(
          border: Border.all(
            width: AppDimensions.borderWidth,
            color: AppColors.gray03,
          ),
          // shadowBottom: true,
          // shadowTop: true,
          // shadowStart: true,
          // shadowEnd: true,
          padding: const EdgeInsetsDirectional.all(
            AppDimensions.marginOrPadding16,
          ),
          child: const ProfileImageAndNameView(),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // My ads
        ProfileSectionCardWidget(
          imagePath: appAssets.classifiedAds,
          title: context.localization.classifiedAds,
          subTitle: context.localization.manageYourClassifiedAds,
          onTap: () {
            context.profileToMyAds();
          },
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Security
        ProfileSectionCardWidget(
          imagePath: appAssets.connectionAndSecurity,
          title: context.localization.connectionAndSecurity,
          subTitle: context.localization.protectYourAccountAndReviewSecurityLevel,
          onTap: () {
            context.profileToSecurity();
          },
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

        // Logout
        AppButtonWidget(
          text: isLoggingOut ? '' : context.localization.logout,
          icon: !isLoggingOut
              ? null
              : AppProgressWidget(
                  size: AppDimensions.circleSize20,
                  lineWidth: AppDimensions.thickness03,
                  color: context.theme.colorScheme.onSurface,
                ),
          isGradient: false,
          isBordered: true,
          borderColor: context.theme.colorScheme.onSurface,
          textColor: context.theme.colorScheme.onSurface,
          color: AppColors.transparent,
          onPressed: () async {
            await context.showAlertDialog(
              message: context.localization.areYouSureToLogout,
              dialogTypeEnum: DialogTypeEnum.neutral,
              onOk: () async {
                final controller = ref.read(
                  profileControllerProvider.notifier,
                );
                controller.logout(
                  onSuccess: (
                    String message,
                  ) async {},
                  onFailure: (
                    String message,
                    DialogTypeEnum dialogTypeEnum,
                  ) async {
                    await context.showAlertDialog(
                        message: message,
                        dialogTypeEnum: DialogTypeEnum.error,
                        onOk: () {
                          context.pop();
                        });
                  },
                );
              },
              onCancel: () {
                context.pop();
              },
            );
          },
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
    );
  }
}
