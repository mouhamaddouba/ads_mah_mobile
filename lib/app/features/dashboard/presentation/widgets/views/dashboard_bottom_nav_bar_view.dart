import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_liquid_nav_bar.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/enum/dashboard_page_enum.dart';
import '../../providers/dashboard_controller_provider.dart';

/// Floating glass navigation of the dashboard (redesign).
class DashboardBottomNavBarView extends ConsumerWidget {
  const DashboardBottomNavBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedPageKey = ref.watch(
      dashboardControllerProvider.select(
        (value) => value.selectedPageKey,
      ),
    );

    final isGuest = ref.read(authServiceProvider).isGuest;
    final localization = context.localization;

    return AppLiquidNavBar(
      selectedKey: selectedPageKey,
      items: [
        AppLiquidNavItem(
          key: DashboardPageEnum.home.key,
          icon: Icons.home_outlined,
          activeIcon: Icons.home_rounded,
          label: localization.home,
        ),
        AppLiquidNavItem(
          key: DashboardPageEnum.adsSearch.key,
          icon: Icons.search_rounded,
          activeIcon: Icons.manage_search_rounded,
          label: localization.search,
        ),
        if (!isGuest)
          AppLiquidNavItem(
            key: DashboardPageEnum.favoriteAds.key,
            icon: Icons.favorite_outline_rounded,
            activeIcon: Icons.favorite_rounded,
            label: localization.favorites,
          ),
        AppLiquidNavItem(
          key: DashboardPageEnum.settings.key,
          icon: Icons.person_outline_rounded,
          activeIcon: Icons.person_rounded,
          label: localization.settings,
        ),
      ],
      onSelected: (
        String key,
      ) {
        ref
            .read(
              dashboardControllerProvider.notifier,
            )
            .updateSelectedPageKey(
              value: key,
            );
      },
    );
  }
}
