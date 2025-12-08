import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_tab_bar_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/riverpod/app_async_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/dashboard_bottom_nav_bar_items_list_provider.dart';
import '../../providers/dashboard_controller_provider.dart';

class DashboardBottomNavBarView extends ConsumerWidget {
  const DashboardBottomNavBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final itemsAsyncValue = ref.watch(
      dashboardBottomNavBarItemsListProvider(
        context,
      ),
    );

    return AppAsyncValueWidget<Map<String, AppTabBarItem>>(
      value: itemsAsyncValue,
      data: (
        Map<String, AppTabBarItem> data,
      ) {
        return Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? child,
          ) {
            final selectedPageKey = ref
                .watch(
                  dashboardControllerProvider,
                )
                .selectedPageKey;

            return AppTabBarWidget(
              selectedKey: selectedPageKey,
              items: data,
              isBottomIndicator: false,
              selectedItemBackgroundColor: context.theme.colorScheme.primary.applyOpacity(
                value: 0.2,
              ),
              selectedItemColor: context.theme.colorScheme.onSurface,
              unselectedItemColor: context.theme.colorScheme.onSurface.applyOpacity(
                value: 0.4,
              ),
              onTap: (
                String key,
              ) {
                final controller = ref.read(
                  dashboardControllerProvider.notifier,
                );
                controller.updateSelectedPageKey(
                  value: key,
                );
              },
            );
          },
        );
      },
    );
  }
}