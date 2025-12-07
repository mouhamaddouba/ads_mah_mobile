import 'package:flutter/material.dart';

import '../../../core/values/enums/ad_widget_variation_enum.dart';
import '../../../core/values/enums/ads_sort_type_enum.dart';
import '../view_models/ad_view_model.dart';

@immutable
class AdsUiState {
  final bool isLoadingAdViewModels;
  final AdsSortTypeEnum sortType;
  final String searchText;
  final List<AdViewModel> viewModels;
  final List<AdViewModel> filteredViewModels;
  final AdWidgetVariationEnum widgetVariation;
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

  final Map<String, int> adCategoryTitleToAdOccurrences;
  final String selectedCategoryTitleFilter;

  final Set<int> currentAdIdsBeingFavoriteToggled;

  bool get isDoingOperation => isLoadingAdViewModels;

  const AdsUiState({
    required this.isLoadingAdViewModels,
    required this.sortType,
    required this.searchText,
    required this.viewModels,
    required this.filteredViewModels,
    required this.widgetVariation,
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
        onAdFavoriteToggled: onAdFavoriteToggled ?? this.onAdFavoriteToggled,
        onGoToSearch: onGoToSearch ?? this.onGoToSearch,
      );
}