import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_tab_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/my_ads_controller_provider.dart';
import '../../providers/my_ads_tab_view_tab_bar_items_provider.dart';

class MyAdsTabViewTabBarView extends ConsumerWidget {
  const MyAdsTabViewTabBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final itemsAsyncValue = ref.watch(
      myAdsTabViewTabBarItemsProvider,
    );

    final tabViewSelectedTab = ref.watch(
      myAdsControllerProvider.select(
        (value) => value.tabViewSelectedTab,
      ),
    );

    // return AppAsyncValueWidget<Map<String, AppTabBarItem>>(
    //   value: itemsAsyncValue,
    //   data: (
    //     Map<String, AppTabBarItem> data,
    //   ) {
    return AppTabBarWidget(
      selectedKey: tabViewSelectedTab.key,
      onTap: (
        String key,
      ) {
        final controller = ref.read(
          myAdsControllerProvider.notifier,
        );
        controller.updateTabViewSelectedTab(
          selectedTabKey: key,
        );
      },
      items: itemsAsyncValue,
      isBottomIndicator: true,
      bottomIndicatorThickness: AppDimensions.thickness02,
      selectedItemColor: context.theme.primaryColor,
      unselectedItemColor: context.theme.colorScheme.onSurface.applyOpacity(
        value: 0.5,
      ),
    );
    // },
    // );
  }
}