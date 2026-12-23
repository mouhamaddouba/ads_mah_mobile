import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_widget_variation_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ads_sort_type_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/ads_view.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/core/motion/app_drifting_empty_state.dart';
import 'package:ads_mah_mobile/app/core/motion/app_orbit_loader.dart';
import 'package:ads_mah_mobile/app/features/dashboard/core/enum/dashboard_page_enum.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../domain/entities/ad.dart';
import '../../../ads_search/values/search_texts.dart';
import '../../providers/favorite_ads_controller_provider.dart';
import '../favorite_ads_empty_action_widget.dart';

class FavoriteAdsFavoritedAdsAdsListView extends ConsumerWidget {
  const FavoriteAdsFavoritedAdsAdsListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingFavoritedAds = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.isLoadingFavoritedAds,
      ),
    );

    final favoritedAds = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.favoritedAds,
      ),
    );

    final texts = SearchTexts.of(context);

    // Loading
    if (isLoadingFavoritedAds) {
      return const Padding(
        padding: EdgeInsets.only(top: 60),
        child: Center(child: AppOrbitLoader(size: 36)),
      );
    }

    // Nothing saved yet
    if (favoritedAds.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: 30),
        child: AppDriftingEmptyState(
          icon: Icons.favorite_rounded,
          tint: const Color(0xFFD2553F),
          title: texts.noSavedTitle,
          message: texts.noSavedMessage,
          action: FavoriteAdsEmptyActionWidget(
            label: texts.browseAds,
            icon: Icons.explore_outlined,
            onTap: () => ref.read(dashboardControllerProvider.notifier).updateSelectedPageKey(value: DashboardPageEnum.home.key),
          ),
        ),
      );
    }

    return AdsView(
      isShowOnlyFavorited: true,
      widgetVariation: AdWidgetVariationEnum.vertical,
      allowedSortTypes: [
        ...AdsSortTypeEnum.values,
      ]..remove(
          AdsSortTypeEnum.popular,
        ),
      isWithSort: true,
      isWithCategoryTitleFilter: true,
      isWithGoToSearch: false,
      isWithFavorite: true,
      ads: favoritedAds,
      onAdFavoriteToggled: (
        int adId,
        bool newIsFavorited,
      ) {
        if (!newIsFavorited) {
          final unfavoritedAd = favoritedAds.firstWhere(
            (
              Ad ad,
            ) {
              return ad.id == adId;
            },
          );

          final adsController = ref.read(
            adsControllerProvider.notifier,
          );
          adsController.removeAds(
            ads: [
              unfavoritedAd,
            ],
          );

          final controller = ref.read(
            favoriteAdsControllerProvider.notifier,
          );
          controller.removeFavoritedAds(
            adIds: [
              adId,
            ],
          );
        }
      },
    );
  }
}