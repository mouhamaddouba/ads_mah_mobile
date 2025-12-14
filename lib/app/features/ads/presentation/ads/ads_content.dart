import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_widget_variation_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_favorite_changes_tracking_provider.dart';
import 'providers/ad_widget_is_with_boosts_tags_provider.dart';
import 'providers/ad_widget_is_with_favorite_provider.dart';
import 'providers/ad_widget_variation_provider.dart';
import 'providers/ad_widget_view_model_provider.dart';
import 'widgets/ad/ad_widget.dart';
import 'widgets/views/ads_category_title_filter_view.dart';
import 'widgets/views/ads_count_view.dart';
import 'widgets/views/ads_filter_active_filters_view.dart';
import 'widgets/views/ads_filter_and_title_search_view.dart';
import 'widgets/views/ads_header_view.dart';
import 'widgets/views/ads_sort_view.dart';
import 'widgets/views/manage_controls/ads_manage_controls_view.dart';

class AdsContent extends ConsumerWidget {
  const AdsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingAdViewModels = ref.watch(
      adsControllerProvider.select(
        (value) => value.isLoadingAdViewModels,
      ),
    );

    final viewModels = ref.watch(
      adsControllerProvider.select(
        (value) => value.filteredViewModels,
      ),
    );

    // final isShowOnlyFavorited = ref.watch(
    //   adsControllerProvider.select(
    //     (value) => value.isShowOnlyFavorited,
    //   ),
    // );

    final adsFavoriteChangesTracking = ref.watch(
      adsFavoriteChangesTrackingProvider,
    );

    final widgetVariation = ref.watch(
      adsControllerProvider.select(
        (value) => value.widgetVariation,
      ),
    );

    final isWithSort = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithSort,
      ),
    );

    final isWithAdTitleSearch = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithAdTitleSearch,
      ),
    );

    final adsCount = ref.watch(
      adsControllerProvider.select(
        (value) => value.adsCount,
      ),
    );

    final isWithAutomaticAdsCount = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithAutomaticAdsCount,
      ),
    );

    final isTitleBeforeAds = ref.watch(
      adsControllerProvider.select(
        (value) => value.isTitleBeforeAds,
      ),
    );

    final isWithFilter = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithFilter,
      ),
    );

    final activeFilters = ref.watch(
      adsControllerProvider.select(
        (value) => value.activeFilters,
      ),
    );

    final isWithCategoryTitleFilter = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithCategoryTitleFilter,
      ),
    );

    final isWithFavorite = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithFavorite,
      ),
    );

    final isWithBoostsTags = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithBoostsTags,
      ),
    );

    // final isWithSelection = ref.watch(
    //   adsControllerProvider.select(
    //         (value) => value.isWithSelection,
    //   ),
    // );

    final isWithGoToSearch = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithGoToSearch,
      ),
    );

    final title = ref.watch(
      adsControllerProvider.select(
        (value) => value.title,
      ),
    );

    // if (isLoadingAdViewModels) {
    //   return const Center(
    //     child: AppProgressWidget(),
    //   );
    // }

    final adsList = List.generate(
      viewModels.length,
      (
        int index,
      ) {
        // if (isShowOnlyFavorited) {
        //   final ad = viewModels[index].data;
        //   final adFavoriteChange = adsFavoriteChangesTracking[ad.id ?? -1];
        //
        //   final isAdFavoriteChangeNull = adFavoriteChange == null;
        //   final isAdFavoritedNull = ad.isFavorited == null;
        //
        //   if (!isAdFavoriteChangeNull && adFavoriteChange == false) {
        //     return const SizedBox.shrink();
        //   }
        //   if (!isAdFavoritedNull && ad.isFavorited == false) {
        //     return const SizedBox.shrink();
        //   }
        // }

        return ProviderScope(
          overrides: [
            adWidgetViewModelProvider.overrideWithValue(
              viewModels[index],
            ),
            adWidgetVariationProvider.overrideWithValue(
              widgetVariation,
            ),
            adWidgetIsWithFavoriteProvider.overrideWithValue(
              isWithFavorite,
            ),
            adWidgetIsWithBoostsTagsProvider.overrideWithValue(
              isWithBoostsTags,
            ),
          ],
          child: const AdWidget().addMargin(
            start: widgetVariation.isVertical
                ? AppDimensions.zero
                :
                // index == 0
                //         ? AppDimensions.zero
                //         :
                AppDimensions.marginOrPadding10,
            top: !widgetVariation.isVertical
                ? AppDimensions.zero
                :
                // index == 0
                //         ? AppDimensions.zero
                //         :
                AppDimensions.marginOrPadding10,
          ),
        );
      },
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppDimensions.marginOrPadding24,
      children: [
        // Title and go to search
        if (title.isNotNullOrEmpty || isWithGoToSearch)
          if (!isTitleBeforeAds) const AdsHeaderView(),

        // Filter and title search
        if (isWithFilter || isWithAdTitleSearch) const AdsFilterAndTitleSearchView(),

        // Sort
        if (isWithSort) const AdsSortView(),

        // Category title filter
        if (isWithCategoryTitleFilter) const AdsCategoryTitleFilterView(),

        // Manage controls
        if (widgetVariation == AdWidgetVariationEnum.manage) const AdsManageControlsView(),

        // Title and go to search (Before ads)
        if (isTitleBeforeAds) const AdsHeaderView(),

        // Ads count
        if (adsCount != null || isWithAutomaticAdsCount) const AdsCountView(),

        // Active filters
        if (activeFilters.isNotNullOrEmpty) const AdsFilterActiveFiltersView(),

        // Ads list
        widgetVariation.isVertical
            ? Column(
                children: [
                  ...adsList,
                ],
              )
            : SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: adsList,
                ),
              ),
      ],
    );
  }
}