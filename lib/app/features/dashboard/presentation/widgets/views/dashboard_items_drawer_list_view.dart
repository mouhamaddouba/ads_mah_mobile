import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/widgets/drawer_item_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../auth/providers/auth_service_provider.dart';
import '../../../domain/drawer_item.dart';
import 'dashboard_drawer_categories_view.dart';
import 'dashboard_drawer_profile_view.dart';

class DashboardItemsDrawerListView extends ConsumerWidget {
  const DashboardItemsDrawerListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final authService = ref.watch(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    // final itemsAsyncValue = ref.watch(
    //   dashboardDrawerItemsListProvider(
    //     context,
    //   ),
    // );

    // return AppAsyncValueWidget<List<DrawerItem>>(
    //   value: itemsAsyncValue,
    //   data: (
    //     List<DrawerItem> data,
    //   ) {
    return AppContainerWidget(
      // decoration: BoxDecoration(
      //   color: context.theme.colorScheme.surface,
      //   borderRadius: const BorderRadiusDirectional.only(
      //     topEnd: Radius.circular(
      //       AppDimensions.radius08,
      //     ),
      //     bottomEnd: Radius.circular(
      //       AppDimensions.radius08,
      //     ),
      //   ),
      // ),
      child:
          // ListView(
          //   padding: const EdgeInsetsDirectional.only(
          //     start: AppDimensions.marginOrPadding16,
          //     top: AppDimensions.marginOrPadding60,
          //     end: AppDimensions.marginOrPadding16,
          //     bottom: AppDimensions.marginOrPadding16,
          //   ),
          //   scrollDirection: Axis.vertical,
          //   itemCount: data.length,
          //   itemBuilder: (
          //     BuildContext context,
          //     int index,
          //   ) {
          //     return DrawerItemWidget(
          //       drawerItem: data[index],
          //     );
          //   },
          //   separatorBuilder: (
          //     BuildContext context,
          //     int index,
          //   ) {
          //     return const SizedBox(
          //       height: AppDimensions.marginOrPadding04,
          //     );
          //   },
          // ),
          SafeArea(
            child: Column(
              spacing: AppDimensions.zero,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                AppTextWidget(
                  context.localization.tarbooshPlatformForClassifiedAds,
                  fontSize: AppDimensions.fontSize20,
                ).addMargin(
                  start: AppDimensions.marginOrPadding10,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Divider
                const AppDividerWidget(
                  color: AppColors.gray03,
                  top: AppDimensions.marginOrPadding10,
                  bottom: AppDimensions.marginOrPadding10,
                ),

                // Publish Ad
                DrawerItemWidget(
                  drawerItem: DrawerItem(
                    iconData: Icons.add_box_outlined,
                    title: context.localization.publishAnAd,
                    onTap: () async {
                      final controller = ref.read(
                        dashboardControllerProvider.notifier,
                      );
                      controller.toPublishAd();
                    },
                  ),
                ),

                // Ads search
                DrawerItemWidget(
                  drawerItem: DrawerItem(
                    iconData: Icons.search,
                    title: context.localization.search,
                    onTap: () async {
                      final controller = ref.read(
                        dashboardControllerProvider.notifier,
                      );
                      controller.toAdsSearch();
                    },
                  ),
                ),

                // Divider
                const AppDividerWidget(
                  color: AppColors.gray03,
                  top: AppDimensions.marginOrPadding10,
                  bottom: AppDimensions.marginOrPadding10,
                ),

                // Messages
                DrawerItemWidget(
                  drawerItem: DrawerItem(
                    iconData: Icons.message_outlined,
                    title: context.localization.messages,
                    onTap: () async {
                      ref.router.pushNamed(
                        AppRouterEnum.chat.name,
                      );
                    },
                  ),
                ),

                // Favorite Ads
                DrawerItemWidget(
                  drawerItem: DrawerItem(
                    iconData: Icons.favorite_outline,
                    title: context.localization.favorites,
                    onTap: () async {
                      final controller = ref.read(
                        dashboardControllerProvider.notifier,
                      );
                      controller.toFavoriteAds();
                    },
                  ),
                ),

                // Notifications
                DrawerItemWidget(
                  drawerItem: DrawerItem(
                    iconData: Icons.notifications_none_outlined,
                    title: context.localization.notifications,
                    onTap: () async {
                      final controller = ref.read(
                        dashboardControllerProvider.notifier,
                      );
                      controller.toNotifications();
                    },
                  ),
                ),

                // About app
                DrawerItemWidget(
                  drawerItem: DrawerItem(
                    // iconData: Icons.settings_outlined,
                    iconData: Icons.info_outline,
                    title: context.localization.about,
                    onTap: () async {
                      final controller = ref.read(
                        dashboardControllerProvider.notifier,
                      );
                      controller.toAppSettings();
                    },
                  ),
                ),

                // Divider
                const AppDividerWidget(
                  color: AppColors.gray03,
                  top: AppDimensions.marginOrPadding10,
                  bottom: AppDimensions.marginOrPadding10,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Categories title
                AppTextWidget(
                  context.localization.categories,
                  // textColor: context.theme.colorScheme.primary,
                ).addMargin(
                  start: AppDimensions.marginOrPadding10,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Categories
                Expanded(
                  child: const DashboardDrawerCategoriesView(),
                ),

                // Divider
                const AppDividerWidget(
                  color: AppColors.gray03,
                  top: AppDimensions.marginOrPadding10,
                  bottom: AppDimensions.marginOrPadding10,
                ),

                // Profile
                if (!isGuest) const DashboardDrawerProfileView(),

                // Log in
                if (isGuest)
                  DrawerItemWidget(
                    drawerItem: DrawerItem(
                      iconData: Icons.person_outline,
                      title: context.localization.login,
                      onTap: () async {
                        final controller = ref.read(
                          dashboardControllerProvider.notifier,
                        );
                        controller.toLogin();
                      },
                    ),
                  ),
              ],
            ),
          ),
    );
    // },
    // );
  }
}
