import 'package:ads_mah_mobile/app/global_widgets/app_tab_bar_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/enum/dashboard_page_enum.dart';

final dashboardBottomNavBarItemsListProvider =
    FutureProvider.autoDispose.family<Map<String, AppTabBarItem>, BuildContext>(
  (ref, context) async {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    return {
      // Home
      DashboardPageEnum.home.key: AppTabBarItem(
        text: localizations.home,
        icon: Icons.home_outlined,
      ),

      // Products
      DashboardPageEnum.products.key: AppTabBarItem(
        text: localizations.search,
        icon: Icons.search_rounded,
      ),

      // Favorites
      DashboardPageEnum.favorites.key: AppTabBarItem(
        text: localizations.favorites,
        icon: Icons.bookmark_border_rounded,
      ),

      // Settings
      DashboardPageEnum.settings.key: AppTabBarItem(
        text: localizations.settings,
        icon: Icons.settings_outlined,
      ),
    };
  },
);