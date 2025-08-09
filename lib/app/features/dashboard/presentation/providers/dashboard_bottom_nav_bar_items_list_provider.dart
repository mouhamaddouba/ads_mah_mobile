import 'package:ads_mah_mobile/app/global_widgets/app_tab_bar_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/enum/dashboard_page_enum.dart';

final dashboardBottomNavBarItemsListProvider = FutureProvider.autoDispose.family<List<AppTabBarItem>, BuildContext>(
  (ref, context) async {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    return [
      // Home
      AppTabBarItem(
        key: DashboardPageEnum.home.key,
        text: localizations.home,
        iconData: Icons.home_outlined,
      ),

      // Products
      AppTabBarItem(
        key: DashboardPageEnum.products.key,
        text: localizations.search,
        iconData: Icons.search_rounded,
      ),

      // Favorites
      AppTabBarItem(
        key: DashboardPageEnum.favorites.key,
        text: localizations.favorites,
        iconData: Icons.bookmark_border_rounded,
      ),

      // Settings
      AppTabBarItem(
        key: DashboardPageEnum.settings.key,
        text: localizations.settings,
        iconData: Icons.settings_outlined,
      ),
    ];
  },
);
