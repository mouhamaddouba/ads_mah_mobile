import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_widget_variation_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/ads_view.dart';
import 'package:ads_mah_mobile/app/core/motion/app_drifting_empty_state.dart';
import 'package:ads_mah_mobile/app/core/motion/app_orbit_loader.dart';
import 'package:ads_mah_mobile/app/features/dashboard/core/enum/dashboard_page_enum.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../ads_search/values/search_texts.dart';
import '../../providers/favorite_ads_controller_provider.dart';
import '../favorite_ads_empty_action_widget.dart';

class FavoriteAdsFollowedUsersAdsListView extends ConsumerWidget {
  const FavoriteAdsFollowedUsersAdsListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final texts = SearchTexts.of(context);

    final isLoadingFollowedUsers = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.isLoadingFollowedUsers,
      ),
    );

    final followedUsersAds = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.followedUsersAds,
      ),
    );

    // Loading
    if (isLoadingFollowedUsers) {
      return const Padding(
        padding: EdgeInsets.only(top: 60),
        child: Center(child: AppOrbitLoader(size: 36)),
      );
    }

    // Nobody followed yet
    if (followedUsersAds.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: 30),
        child: AppDriftingEmptyState(
          icon: Icons.people_alt_rounded,
          tint: const Color(0xFF3F7FB5),
          title: texts.noFollowingTitle,
          message: texts.noFollowingMessage,
          action: FavoriteAdsEmptyActionWidget(
            label: texts.browseAds,
            icon: Icons.explore_outlined,
            onTap: () => ref.read(dashboardControllerProvider.notifier).updateSelectedPageKey(value: DashboardPageEnum.home.key),
          ),
        ),
      );
    }

    return AdsView(
      widgetVariation: AdWidgetVariationEnum.vertical,
      isWithGoToSearch: false,
      isWithFavorite: true,
      ads: followedUsersAds,
    );
  }
}
