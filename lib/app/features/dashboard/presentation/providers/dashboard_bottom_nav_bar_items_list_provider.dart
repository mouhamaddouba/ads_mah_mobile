import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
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

    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    return {
      // Home
      DashboardPageEnum.home.key: AppTabBarItem(
        // text: localizations.home,
        icon: Icons.home_outlined,
      ),

      // Ads search
      DashboardPageEnum.adsSearch.key: AppTabBarItem(
        // text: localizations.search,
        icon: Icons.search_rounded,
      ),

      // Favorite ads
      if (!isGuest)
        DashboardPageEnum.favoriteAds.key: AppTabBarItem(
          // text: localizations.favorites,
          // icon: Icons.bookmark_border_rounded,
          icon: Icons.favorite_outline,
        ),

      // Settings
      DashboardPageEnum.settings.key: AppTabBarItem(
        // text: localizations.settings,
        icon: Icons.settings_outlined,
      ),
    };
  },
);