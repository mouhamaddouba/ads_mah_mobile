import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/favorite_ads_controller_provider.dart';
import '../../providers/favorite_ads_favorited_ads_controller_provider.dart';

class FavoriteAdsFavoritedAdsFilterView extends ConsumerWidget {
  const FavoriteAdsFavoritedAdsFilterView({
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

    final selectedFavoritedAdsCategoryFilter = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.selectedFavoritedAdsCategoryFilter,
      ),
    );

    final favoritedAds = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.favoritedAds,
      ),
    );

    final favoriteAdsCategoryTitles = <String>{};

    for (final ad in favoritedAds) {
      final title = ad.category?.title;

      if (title != null) {
        favoriteAdsCategoryTitles.add(
          title,
        );
      }
    }

    return Wrap(
      spacing: AppDimensions.marginOrPadding10,
      runSpacing: AppDimensions.marginOrPadding10,
      children: favoriteAdsCategoryTitles.map(
        (
          String categoryTitle,
        ) {
          final isSelected = selectedFavoritedAdsCategoryFilter == categoryTitle;

          return AppSkeletonizerWidget(
            isLoading: isLoadingFavoritedAds,
            isIgnoreWidget: true,
            child: IntrinsicWidth(
              child: AppButtonWidget(
                text: categoryTitle,
                textColor: isSelected
                    ? context.theme.colorScheme.onPrimary
                    : context.theme.colorScheme.onSurface,
                color:
                    isSelected ? context.theme.colorScheme.primary : context.theme.colorScheme.surface,
                isBordered: !isSelected,
                borderColor: context.theme.colorScheme.onSurface,
                isGradient: false,
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: AppDimensions.marginOrPadding06,
                ),
                // height: AppDimensions.height40,
                // radius: AppDimensions.radius06,
                onPressed: () {
                  final controller = ref.read(
                    favoriteAdsControllerProvider.notifier,
                  );
                  controller.updateSelectedFavoritedAdsCategoryFilter(
                    categoryTitle: categoryTitle,
                  );

                  final favoritedAdsController = ref.read(
                    favoriteAdsFavoritedAdsControllerProvider,
                  );
                  favoritedAdsController.updateCategoryFilter(
                    categoryTitle: categoryTitle,
                  );
                },
              ),
            ),
          );
        },
      ).toList(),
    );
  }
}