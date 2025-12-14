import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:flutter/material.dart';

import '../../../core/values/enums/ad_status_enum.dart';
import '../../../core/values/enums/ad_widget_variation_enum.dart';
import '../../../core/values/enums/ads_sort_type_enum.dart';
import '../../../domain/entities/ad.dart';
import '../view_models/ad_view_model.dart';

@immutable
class AdsUiState {
  final bool isLoadingAdViewModels;
  final AdsSortTypeEnum sortType;
  final String searchText;
  final List<AdViewModel> viewModels;
  final List<AdViewModel> filteredViewModels;
  final AdWidgetVariationEnum widgetVariation;

  // final bool isWithSelection;
  final bool isWithAdTitleSearch;
  final bool isWithSort;
  final List<AdsSortTypeEnum> allowedSortTypes;
  final int? adsCount;
  final bool isWithAutomaticAdsCount;
  final bool isTitleBeforeAds;
  final bool isWithFilter;
  final List<String>? activeFilters;
  final bool isWithCategoryTitleFilter;
  final bool isWithLocationFilter;
  final bool isWithBoostsTags;
  final bool isWithFavorite;
  final bool isWithGoToSearch;
  final String title;
  final bool isShowOnlyFavorited;
  final void Function(
    int adId,
    bool newIsFavorited,
  )? onAdFavoriteToggled;
  final void Function(
    int categoryId,
  )? onGoToSearch;

  bool get isTogglingAdStatuses {
    return currentAdIdsBeingStatusToggled.isNotNullOrEmpty;
  }

  final Map<String, int> adCategoryTitleToAdOccurrences;
  final String selectedCategoryTitleFilter;

  final Set<int> currentAdIdsBeingFavoriteToggled;
  final Set<int> currentAdIdsBeingStatusToggled;
  final Set<int> currentAdIdsBeingDeleted;

  final Set<int> currentSelectedAdIds;

  bool get isAnyAdSelected {
    return currentSelectedAdIds.isNotNullOrEmpty;
  }

  bool get isAllAdsSelected {
    final allIds = filteredViewModels.map(
      (
        AdViewModel model,
      ) {
        return model.data.id!;
      },
    ).toSet();

    return currentSelectedAdIds.containsAll(
      allIds,
    );
  }

  bool get isAllAdsBeingDeleted {
    final adIds = ads.map(
      (
        Ad ad,
      ) {
        return ad.id!;
      },
    ).toList();

    return currentAdIdsBeingDeleted.containsAll(
      adIds,
    );
  }

  bool isAdSelected({
    required int id,
  }) {
    return currentSelectedAdIds.contains(
      id,
    );
  }

  bool isAdBeingStatusToggled({
    required int id,
  }) {
    return currentAdIdsBeingStatusToggled.contains(
      id,
    );
  }

  bool isAdBeingDeleted({
    required int id,
  }) {
    return currentAdIdsBeingDeleted.contains(
      id,
    );
  }

  List<Ad> adsWithoutRedundantStatusToggle({
    List<Ad>? specificAds,
    required AdStatusEnum multipleAdsNewStatus,
  }) {
    return [
      ...specificAds ?? ads,
    ]..removeWhere(
        (
          Ad ad,
        ) {
          return ad.status == multipleAdsNewStatus;
        },
      );
  }

  List<Ad> adsWithoutAdsBeingDeleted({
    List<Ad>? specificAds,
  }) {
    return [
      ...specificAds ?? ads,
    ]..removeWhere(
        (
          Ad ad,
        ) {
          return currentAdIdsBeingDeleted.contains(
            ad.id,
          );
        },
      );
  }

  List<Ad> get selectedAds {
    if (currentSelectedAdIds.length == viewModels.length) {
      return ads;
    }

    return ads.where(
      (
        Ad ad,
      ) {
        return currentSelectedAdIds.contains(
          ad.id,
        );
      },
    ).toList();
  }

  List<Ad> get ads {
    return viewModels.map(
      (
        AdViewModel viewModel,
      ) {
        return viewModel.data;
      },
    ).toList();
  }

  bool get isDoingOperation => isLoadingAdViewModels;

  const AdsUiState({
    required this.isLoadingAdViewModels,
    required this.sortType,
    required this.searchText,
    required this.viewModels,
    required this.filteredViewModels,
    required this.widgetVariation,
    // required this.isWithSelection,
    required this.isWithAdTitleSearch,
    required this.isWithSort,
    required this.allowedSortTypes,
    required this.adsCount,
    required this.isWithAutomaticAdsCount,
    required this.isTitleBeforeAds,
    required this.isWithFilter,
    required this.activeFilters,
    required this.isWithCategoryTitleFilter,
    required this.isWithLocationFilter,
    required this.isWithBoostsTags,
    required this.isWithFavorite,
    required this.isWithGoToSearch,
    required this.title,
    required this.isShowOnlyFavorited,
    required this.adCategoryTitleToAdOccurrences,
    required this.selectedCategoryTitleFilter,
    required this.currentAdIdsBeingFavoriteToggled,
    required this.currentAdIdsBeingStatusToggled,
    required this.currentAdIdsBeingDeleted,
    required this.currentSelectedAdIds,
    required this.onAdFavoriteToggled,
    required this.onGoToSearch,
  });

  AdsUiState.defaultObj()
      : this(
          isLoadingAdViewModels: true,
          sortType: AdsSortTypeEnum.values.first,
          searchText: '',
          viewModels: AdViewModel.defaultObj().mockData,
          filteredViewModels: AdViewModel.defaultObj().mockData,
          widgetVariation: AdWidgetVariationEnum.horizontal,
          // isWithSelection: false,
          isWithAdTitleSearch: false,
          isWithSort: false,
          allowedSortTypes: AdsSortTypeEnum.values,
          adsCount: null,
          isWithAutomaticAdsCount: false,
          isTitleBeforeAds: false,
          isWithFilter: false,
          activeFilters: null,
          isWithCategoryTitleFilter: false,
          isWithLocationFilter: false,
          isWithBoostsTags: false,
          isWithFavorite: false,
          isWithGoToSearch: true,
          title: '',
          isShowOnlyFavorited: false,
          adCategoryTitleToAdOccurrences: const {},
          selectedCategoryTitleFilter: '',
          currentAdIdsBeingFavoriteToggled: {},
          currentAdIdsBeingStatusToggled: {},
          currentAdIdsBeingDeleted: {},
          currentSelectedAdIds: {},
          onAdFavoriteToggled: null,
          onGoToSearch: null,
        );

  AdsUiState copyWith({
    bool? isLoadingAdViewModels,
    AdsSortTypeEnum? sortType,
    String? searchText,
    List<AdViewModel>? viewModels,
    List<AdViewModel>? filteredViewModels,
    AdWidgetVariationEnum? widgetVariation,
    // bool? isWithSelection,
    bool? isWithAdTitleSearch,
    bool? isWithSort,
    List<AdsSortTypeEnum>? allowedSortTypes,
    int? adsCount,
    bool? isWithAutomaticAdsCount,
    bool? isTitleBeforeAds,
    bool? isWithFilter,
    List<String>? activeFilters,
    bool? isWithCategoryTitleFilter,
    bool? isWithLocationFilter,
    bool? isWithBoostsTags,
    bool? isWithFavorite,
    bool? isWithGoToSearch,
    String? title,
    bool? isShowOnlyFavorited,
    Map<String, int>? adCategoryTitleToAdOccurrences,
    String? selectedCategoryTitleFilter,
    Set<int>? currentAdIdsBeingFavoriteToggled,
    Set<int>? currentAdIdsBeingStatusToggled,
    Set<int>? currentAdIdsBeingDeleted,
    Set<int>? currentSelectedAdIds,
    void Function(
      int adId,
      bool newIsFavorited,
    )? onAdFavoriteToggled,
    final void Function(
      int categoryId,
    )? onGoToSearch,
  }) =>
      AdsUiState(
        isLoadingAdViewModels: isLoadingAdViewModels ?? this.isLoadingAdViewModels,
        sortType: sortType ?? this.sortType,
        searchText: searchText ?? this.searchText,
        viewModels: viewModels ?? this.viewModels,
        filteredViewModels: filteredViewModels ?? this.filteredViewModels,
        widgetVariation: widgetVariation ?? this.widgetVariation,
        // isWithSelection: isWithSelection ?? this.isWithSelection,
        isWithAdTitleSearch: isWithAdTitleSearch ?? this.isWithAdTitleSearch,
        isWithSort: isWithSort ?? this.isWithSort,
        allowedSortTypes: allowedSortTypes ?? this.allowedSortTypes,
        adsCount: adsCount ?? this.adsCount,
        isWithAutomaticAdsCount: isWithAutomaticAdsCount ?? this.isWithAutomaticAdsCount,
        isTitleBeforeAds: isTitleBeforeAds ?? this.isTitleBeforeAds,
        isWithFilter: isWithFilter ?? this.isWithFilter,
        activeFilters: activeFilters ?? this.activeFilters,
        isWithCategoryTitleFilter: isWithCategoryTitleFilter ?? this.isWithCategoryTitleFilter,
        isWithLocationFilter: isWithLocationFilter ?? this.isWithLocationFilter,
        isWithBoostsTags: isWithBoostsTags ?? this.isWithBoostsTags,
        isWithFavorite: isWithFavorite ?? this.isWithFavorite,
        isWithGoToSearch: isWithGoToSearch ?? this.isWithGoToSearch,
        title: title ?? this.title,
        isShowOnlyFavorited: isShowOnlyFavorited ?? this.isShowOnlyFavorited,
        adCategoryTitleToAdOccurrences:
            adCategoryTitleToAdOccurrences ?? this.adCategoryTitleToAdOccurrences,
        selectedCategoryTitleFilter: selectedCategoryTitleFilter ?? this.selectedCategoryTitleFilter,
        currentAdIdsBeingFavoriteToggled:
            currentAdIdsBeingFavoriteToggled ?? this.currentAdIdsBeingFavoriteToggled,
        currentAdIdsBeingStatusToggled:
            currentAdIdsBeingStatusToggled ?? this.currentAdIdsBeingStatusToggled,
        currentAdIdsBeingDeleted: currentAdIdsBeingDeleted ?? this.currentAdIdsBeingDeleted,
        currentSelectedAdIds: currentSelectedAdIds ?? this.currentSelectedAdIds,
        onAdFavoriteToggled: onAdFavoriteToggled ?? this.onAdFavoriteToggled,
        onGoToSearch: onGoToSearch ?? this.onGoToSearch,
      );
}