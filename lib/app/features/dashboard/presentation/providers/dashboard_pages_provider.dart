import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads_search/ads_search_page.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/favorite_ads/favorite_ads_page.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../app_settings/presentation/app_settings_page.dart';
import '../../../home/presentation/home_page.dart';
import '../../core/enum/dashboard_options_type_enum.dart';
import '../../core/enum/dashboard_page_enum.dart';
import 'dashboard_controller_provider.dart';

final dashboardPagesProvider = FutureProvider.autoDispose.family<Map<String, Widget>, BuildContext>(
  (ref, context) async {
    return {
      // Home
      DashboardPageEnum.home.key: HomePage(
        openDrawer: () {
          final controller = ref.read(
            dashboardControllerProvider.notifier,
          );
          controller.updateCurrentOptions(
            currentOptions: DashboardOptionsTypeEnum.root,
          );

          context.openDrawer();
        },
      ),

      // Ads search
      DashboardPageEnum.adsSearch.key: AdsSearchPage(),

      // Favorite ads
      DashboardPageEnum.favoriteAds.key: FavoriteAdsPage(),

      // Settings
      DashboardPageEnum.settings.key: AppSettingsPage(
        openDrawer: () {
          context.openDrawer();
        },
      ),
    };
  },
);