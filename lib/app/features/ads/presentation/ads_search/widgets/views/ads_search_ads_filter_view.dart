import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/ad_type_enum.dart';
import '../../../../core/values/enums/ads_sort_type_enum.dart';
import '../../../../domain/entities/ad.dart';
import '../../../ads/providers/ads_controller_provider.dart';
import '../../../ads_filter/ads_filter_view.dart';
import '../../providers/ads_search_controller_provider.dart';

class AdsSearchAdsFilterView extends ConsumerWidget {
  const AdsSearchAdsFilterView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AdsFilterView(
      onSearch: (
        int offset,
        Category? category,
        AdTypeEnum adType,
        AdsSortTypeEnum sortType,
        double? minPrice,
        double? maxPrice,
      ) async {
        final controller = ref.read(
          adsSearchControllerProvider.notifier,
        );
        await controller.getAllFilteredAds(
          offset: offset,
          categoryId: category?.id,
          adType: adType,
          sortType: sortType,
          minPrice: minPrice,
          maxPrice: maxPrice,
          onSuccess: (
            String message,
            int? adsCount,
            List<Ad> filteredAds,
          ) async {
            final adsController = ref.read(
              adsControllerProvider.notifier,
            );
            adsController.updateAds(
              ads: filteredAds,
            );
            adsController.updateTitle(
              title:
                  '${context.localization.classifiedAdsFor} ${(category == null || category.title.isNullOrEmpty) ? context.localization.allCategories : category.title}',
            );
            adsController.updateAdsCount(
              adsCount: adsCount,
            );
            adsController.updateActiveFilters(
              activeFilters: [
                '${context.localization.adType}: ${switch (adType) {
                  AdTypeEnum.supply => context.localization.supply,
                  AdTypeEnum.demand => context.localization.demand,
                }}',
                '${context.localization.sortBy}: ${switch (sortType) {
                  AdsSortTypeEnum.popular => context.localization.popular,
                  AdsSortTypeEnum.latest => context.localization.latest,
                  AdsSortTypeEnum.oldest => context.localization.oldest,
                  AdsSortTypeEnum.priceAscending => context.localization.priceAscending,
                  AdsSortTypeEnum.priceDescending => context.localization.priceDescending,
                  AdsSortTypeEnum.saveLatest => context.localization.latestSaved,
                  AdsSortTypeEnum.saveOldest => context.localization.oldestSaved,
                }}',
                if (minPrice != null)
                  '${context.localization.minimumPrice}: $minPrice ${context.localization.sp}',
                if (maxPrice != null)
                  '${context.localization.maximumPrice}: $maxPrice ${context.localization.sp}',
              ],
            );
          },
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {},
        );
      },
    );
  }
}