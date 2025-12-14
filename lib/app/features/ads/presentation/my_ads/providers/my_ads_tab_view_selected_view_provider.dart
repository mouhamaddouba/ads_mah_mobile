import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/enums/my_ads/my_ads_tab_view_tab_bar_item_enum.dart';
import '../../ads/ads_controller.dart';
import '../../ads/providers/ads_controller_provider.dart';
import '../widgets/views/active_ads/my_ads_active_ads_view.dart';
import '../widgets/views/expired_ads/my_ads_expired_ads_view.dart';
import 'my_ads_controller_provider.dart';

final myAdsTabViewSelectedViewProvider = Provider.autoDispose<Widget>(
  (
    Ref ref,
  ) {
    final tabViewSelectedTab = ref.watch(
      myAdsControllerProvider.select(
        (value) => value.tabViewSelectedTab,
      ),
    );

    return switch (tabViewSelectedTab) {
      MyAdsTabViewTabBarItemEnum.item01 => ProviderScope(
          overrides: [
            adsControllerProvider.overrideWith(
              () => AdsController(),
            ),
          ],
          child: const MyAdsActiveAdsView(),
        ),
      MyAdsTabViewTabBarItemEnum.item02 => ProviderScope(
          overrides: [
            adsControllerProvider.overrideWith(
              () => AdsController(),
            ),
          ],
          child: const MyAdsExpiredAdsView(),
        ),
    };
  },
);