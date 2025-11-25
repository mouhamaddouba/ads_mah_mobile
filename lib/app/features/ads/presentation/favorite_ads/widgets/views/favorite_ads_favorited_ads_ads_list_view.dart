import 'package:ads_mah_mobile/app/features/ads/presentation/ads/ads_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../ads/providers/ads_controller_provider.dart';
import '../../providers/favorite_ads_controller_provider.dart';
import '../../providers/favorite_ads_favorited_ads_controller_provider.dart';

class FavoriteAdsFavoritedAdsAdsListView extends ConsumerWidget {
  const FavoriteAdsFavoritedAdsAdsListView({
    super.key,
  });

  @override
  Widget build(BuildContext context,
      WidgetRef ref,) {
    final favoritedAds = ref.watch(
      favoriteAdsControllerProvider.select(
            (value) => value.favoritedAds,
      ),
    );

    final isLoadingFavoritedAds = ref.watch(
      favoriteAdsControllerProvider.select(
            (value) => value.isLoadingFavoritedAds,
      ),
    );

    if (isLoadingFavoritedAds) {
      return const AppProgressWidget();
    }

    return ProviderScope(
      overrides: [
        adsControllerProvider.overrideWith(
              () =>
              ref.read(
                favoriteAdsFavoritedAdsControllerProvider,
              ),
        ),
      ],
      child: AdsView(
        isVertical: true,
        isWithGoToSearch: false,
        isWithFavorite: true,
        ads: favoritedAds,
      ),
    );
  }
}