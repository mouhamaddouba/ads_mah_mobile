import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../ads/providers/ads_controller_provider.dart';
import '../providers/favorite_ads_controller_provider.dart';

class FavoriteAdsFavoritedAdsFilterChipWidget extends ConsumerWidget {
  final String categoryTitle;

  const FavoriteAdsFavoritedAdsFilterChipWidget({
    super.key,
    required this.categoryTitle,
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

    final isFilterSelected = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.selectedFavoritedAdsCategoryFilter == categoryTitle,
      ),
    );

    print(
      '$categoryTitle changed',
    );

    return AppSkeletonizerWidget(
      isLoading: isLoadingFavoritedAds,
      isIgnoreWidget: true,
      child: AppTextWidget(
        categoryTitle,
        textColor:
            isFilterSelected ? context.theme.colorScheme.onPrimary : context.theme.colorScheme.onSurface,
        backgroundColor:
            isFilterSelected ? context.theme.colorScheme.primary : context.theme.colorScheme.surface,
        withBorder: true,
        borderColor:
            isFilterSelected ? context.theme.colorScheme.primary : context.theme.colorScheme.onSurface,
        // height: AppDimensions.height40,
        // radius: AppDimensions.radius06,
        isChip: true,
        withBackground: true,
        backgroundRadius: AppDimensions.radius06,
        onWidgetTap: () {
          final controller = ref.read(
            favoriteAdsControllerProvider.notifier,
          );
          controller.updateSelectedFavoritedAdsCategoryFilter(
            categoryTitle: categoryTitle,
          );

          final adsController = ref.read(
            adsControllerProvider.notifier,
          );
          adsController.updateCategoryFilter(
            categoryTitle: categoryTitle,
          );
        },
      ),
    );
  }
}