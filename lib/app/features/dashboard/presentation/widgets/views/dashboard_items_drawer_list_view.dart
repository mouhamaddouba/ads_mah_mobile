import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/widgets/drawer_item_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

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
            // Publish Ad
            DrawerItemWidget(
              drawerItem: DrawerItem(
                iconData: Icons.add_box_outlined,
                title: context.localization.publishAnAd,
                onTap: () async {
                  context.pushNamed(
                    AppRouterEnum.publishAd.name,
                  );
                },
              ),
            ),

            // Search Ad
            DrawerItemWidget(
              drawerItem: DrawerItem(
                iconData: Icons.search,
                title: context.localization.search,
                onTap: () async {
                  context.pushNamed(
                    AppRouterEnum.adsSearch.name,
                  );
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
                  context.pushNamed(
                    AppRouterEnum.favoriteAds.name,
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
                  context.pushNamed(
                    AppRouterEnum.favoriteAds.name,
                  );
                },
              ),
            ),

            // Notifications
            DrawerItemWidget(
              drawerItem: DrawerItem(
                iconData: Icons.notifications_none_outlined,
                title: context.localization.notifications,
                onTap: () async {
                  context.pushNamed(
                    AppRouterEnum.notifications.name,
                  );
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
            const DashboardDrawerProfileView(),
          ],
        ),
      ),
    );
    // },
    // );
  }
}