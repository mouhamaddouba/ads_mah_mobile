import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_widget_variation_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/ads_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/favorite_ads_controller_provider.dart';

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

    if (isLoadingFavoritedAds) {
      return const AppProgressWidget();
    }

    return AdsView(
      isShowOnlyFavorited: true,
      widgetVariation: AdWidgetVariationEnum.vertical,
      isWithSort: true,
      isWithCategoryTitleFilter: true,
      isWithGoToSearch: false,
      isWithFavorite: true,
      ads: favoritedAds,
    );
  }
}