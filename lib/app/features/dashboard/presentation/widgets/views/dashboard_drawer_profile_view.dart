import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class DashboardDrawerProfileView extends ConsumerWidget {
  const DashboardDrawerProfileView({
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

    final currentUser = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.currentUser,
      ),
    );

    final profilePictureUri = currentUser.profilePictureUri == null
        ? null
        : '${AppUrls.serverUrl}/storage/${currentUser.profilePictureUri}';

    final username = currentUser.username;

    return AppContainerWidget(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                AppImageWidget(
                  path: profilePictureUri ?? appAssets.user,
                  backgroundColor: profilePictureUri != null ? null : AppColors.gray10,
                  isPadding: profilePictureUri == null,
                  paddingValue:
                      profilePictureUri != null ? AppDimensions.zero : AppDimensions.marginOrPadding12,
                  height: AppDimensions.height60,
                  width: AppDimensions.width60,
                  radius: AppDimensions.radius60,
                  isRounded: true,
                  isCircle: true,
                  isCenter: true,
                  fit: BoxFit.cover,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Username
                AppTextWidget(
                  username ?? context.localization.username,
                  fontWeight: FontWeight.w800,
                  maxLines: 1,
                ),

                // Press here to manage your ads and account tip
                AppTextWidget(
                  context.localization.pressHereToManageYourAdsAndAccount,
                ),
              ],
            ),
          ),

          // Arrow
          AppIconWidget(
            iconData: Icons.arrow_forward_ios,
          ),
        ],
      ),
      onTap: () {
        context.pushNamed(
          AppRouterEnum.profile.name,
        );
      },
    );
  }
}