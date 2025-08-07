import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/@application/favorites/presentation/favorites/favorites_page.dart';
import 'package:ads_mah_mobile/app/features/@application/products/presentation/products/products_page.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../app_settings/presentation/app_settings_page.dart';
import '../../../home/presentation/home_page.dart';
import '../../core/enum/dashboard_page_enum.dart';

final dashboardPagesProvider = FutureProvider.autoDispose.family<Map<String, Widget>, BuildContext>(
  (ref, context) async {
    return {
      // Home
      DashboardPageEnum.home.key: HomePage(
        openDrawer: () {
          context.openDrawer();
        },
      ),

      // Products
      DashboardPageEnum.products.key: ProductsPage(
        withAppBar: true,
        isFavorite: null,
      ),

      // Favorites
      DashboardPageEnum.favorites.key: FavoritesPage(),

      // Settings
      DashboardPageEnum.settings.key: AppSettingsPage(
        openDrawer: () {
          context.openDrawer();
        },
      ),
    };
  },
);
