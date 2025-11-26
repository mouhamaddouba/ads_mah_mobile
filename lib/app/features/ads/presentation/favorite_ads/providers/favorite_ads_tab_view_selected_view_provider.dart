import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/enums/favorite_ads/favorite_ads_tab_view_tab_bar_item_enum.dart';
import '../../ads/ads_controller.dart';
import '../../ads/providers/ads_controller_provider.dart';
import '../widgets/views/favorite_ads_favorited_ads_view.dart';
import '../widgets/views/favorite_ads_followed_users_ads_view.dart';
import 'favorite_ads_controller_provider.dart';

final favoriteAdsTabViewSelectedViewProvider = Provider.autoDispose<Widget>(
  (
    Ref ref,
  ) {
    final tabViewSelectedTab = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.tabViewSelectedTab,
      ),
    );

    return switch (tabViewSelectedTab) {
      FavoriteAdsTabViewTabBarItemEnum.item01 => ProviderScope(
          overrides: [
            adsControllerProvider.overrideWith(
              () => AdsController(),
            ),
          ],
          child: const FavoriteAdsFavoritedAdsView(),
        ),
      FavoriteAdsTabViewTabBarItemEnum.item02 => ProviderScope(
          overrides: [
            adsControllerProvider.overrideWith(
              () => AdsController(),
            ),
          ],
          child: const FavoriteAdsFollowedUsersAdsView(),
        ),
    };
  },
);