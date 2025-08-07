import 'package:ads_mah_mobile/app/global_widgets/app_tab_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/enum/dashboard_page_enum.dart';

final dashboardBottomNavBarItemsListProvider = FutureProvider.autoDispose.family<List<AppTabBarItem>, BuildContext>(
  (ref, context) async {
    return [
      // Home
      AppTabBarItem(
        key: DashboardPageEnum.home.key,
        iconData: Icons.home_outlined,
      ),

      // Products
      AppTabBarItem(
        key: DashboardPageEnum.products.key,
        iconData: Icons.search_rounded,
      ),

      // Map
      AppTabBarItem(
        key: DashboardPageEnum.favorites.key,
        iconData: Icons.bookmark_border_rounded,
      ),

      // Settings
      AppTabBarItem(
        key: DashboardPageEnum.settings.key,
        iconData: Icons.settings_outlined,
        // text: AppStrings.settings.tr,
      ),
    ];
  },
);
