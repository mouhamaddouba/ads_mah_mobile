import 'package:ads_mah_mobile/app/core/motion/app_segmented_control.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/favorite_ads/favorite_ads_tab_view_tab_bar_item_enum.dart';
import '../../../ads_search/values/search_texts.dart';
import '../../providers/favorite_ads_controller_provider.dart';

/// Saved ads / following, as a segmented control with live counts.
class FavoriteAdsTabViewTabBarView extends ConsumerWidget {
  const FavoriteAdsTabViewTabBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final texts = SearchTexts.of(context);
    final tabViewSelectedTab = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.tabViewSelectedTab,
      ),
    );
    final savedCount = ref.watch(favoriteAdsControllerProvider.select((value) => value.favoritedAds.length));
    final followingCount = ref.watch(favoriteAdsControllerProvider.select((value) => value.followedUsers.length));

    return AppSegmentedControl(
      selectedIndex: FavoriteAdsTabViewTabBarItemEnum.values.indexOf(tabViewSelectedTab),
      segmentKey: (index) => ValueKey('favorites-tab-$index'),
      segments: [
        AppSegment(label: texts.savedAds, icon: Icons.favorite_rounded, count: savedCount),
        AppSegment(label: texts.following, icon: Icons.people_alt_outlined, count: followingCount),
      ],
      onChanged: (index) {
        ref.read(favoriteAdsControllerProvider.notifier).updateTabViewSelectedTab(
              selectedTabKey: FavoriteAdsTabViewTabBarItemEnum.values[index].key,
            );
      },
    );
  }
}
