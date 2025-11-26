import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/favorite_ads_controller_provider.dart';
import '../favorite_ads_favorited_ads_filter_chip_widget.dart';

class FavoriteAdsFavoritedAdsFilterView extends HookConsumerWidget {
  const FavoriteAdsFavoritedAdsFilterView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final adCategoryTitleToAdOccurrences = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.adCategoryTitleToAdOccurrences,
      ),
    );

    final favoritedAdsCategoryTitles = adCategoryTitleToAdOccurrences.keys.toSet();

    return Wrap(
      spacing: AppDimensions.marginOrPadding10,
      runSpacing: AppDimensions.marginOrPadding10,
      children: favoritedAdsCategoryTitles
          .map(
            (
              String categoryTitle,
            ) =>
                FavoriteAdsFavoritedAdsFilterChipWidget(
              categoryTitle: categoryTitle,
            ),
          )
          .toList(),
    );
  }
}