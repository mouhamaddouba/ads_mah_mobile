import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/ad_validation_utils.dart';
import '../../../core/values/enums/ad_sort_type_enum.dart';
import '../../../core/values/enums/ad_type_enum.dart';
import '../../../core/values/enums/ad_widget_variation_enum.dart';
import '../view_models/ad_view_model.dart';

@immutable
class AdsUiState {
  final bool isLoadingAdViewModels;
  final AdSortTypeEnum sortType;
  final String searchText;
  final List<AdViewModel> viewModels;
  final List<AdViewModel> filteredViewModels;
  final AdWidgetVariationEnum widgetVariation;
  final bool isWithAdTitleSearch;
  final bool isWithSort;
  final List<AdSortTypeEnum> allowedSortTypes;
  final bool isWithFilter;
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

  final Map<String, int> adCategoryTitleToAdOccurrences;
  final String selectedCategoryTitleFilter;

  // Filter
  final bool isLoadingCategories;
  final List<Category> categories;
  final Map<int, Category> categoryIdToCategory;
  final Map<int, Category> selectedCategoryLevelToCategory;
  final Set<AdTypeEnum> selectedAdTypesFilter;
  final AdSortTypeEnum selectedAdSortTypeFilter;
  final String selectedAdMinPriceFilter;
  final String selectedAdMaxPriceFilter;

  bool get isSelectedAdMinPriceFilterValid => AdValidationUtils.isPriceValid(
        price: selectedAdMinPriceFilter,
      );

  bool get isSelectedAdMaxPriceFilterValid => AdValidationUtils.isPriceValid(
        price: selectedAdMaxPriceFilter,
      );

  Category? get deepestSelectedCategory {
    if (selectedCategoryLevelToCategory.isEmpty) {
      return null;
    }

    final lastLevel = selectedCategoryLevelToCategory.keys.reduce(
      (a, b) => a > b ? a : b,
    );

    final lastCategory = selectedCategoryLevelToCategory[lastLevel]!;

    // final isLeaf = lastCategory.children == null || lastCategory.children!.isEmpty;
    // if (!isLeaf) {
    //   return null;
    // }

    return lastCategory;
  }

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
    required this.isWithFilter,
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
    required this.isLoadingCategories,
    required this.categories,
    required this.categoryIdToCategory,
    required this.selectedCategoryLevelToCategory,
    required this.selectedAdTypesFilter,
    required this.selectedAdSortTypeFilter,
    required this.selectedAdMinPriceFilter,
    required this.selectedAdMaxPriceFilter,
  });

  AdsUiState.defaultObj()
      : this(
          isLoadingAdViewModels: true,
          sortType: AdSortTypeEnum.values.first,
          searchText: '',
          viewModels: AdViewModel.defaultObj().mockData,
          filteredViewModels: AdViewModel.defaultObj().mockData,
          widgetVariation: AdWidgetVariationEnum.horizontal,
          isWithAdTitleSearch: false,
          isWithSort: false,
          allowedSortTypes: AdSortTypeEnum.values,
          isWithFilter: false,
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
          isLoadingCategories: true,
          categories: const [],
          categoryIdToCategory: const {},
          selectedCategoryLevelToCategory: const {},
          selectedAdTypesFilter: {
            AdTypeEnum.values.first,
          },
          selectedAdSortTypeFilter: AdSortTypeEnum.popular,
          selectedAdMinPriceFilter: '',
          selectedAdMaxPriceFilter: '',
        );

  AdsUiState copyWith({
    bool? isLoadingAdViewModels,
    AdSortTypeEnum? sortType,
    String? searchText,
    List<AdViewModel>? viewModels,
    List<AdViewModel>? filteredViewModels,
    AdWidgetVariationEnum? widgetVariation,
    bool? isWithAdTitleSearch,
    bool? isWithSort,
    List<AdSortTypeEnum>? allowedSortTypes,
    bool? isWithFilter,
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
    String? selectedAdMinPriceFilter,
    String? selectedAdMaxPriceFilter,
    void Function(
      int adId,
      bool newIsFavorited,
    )? onAdFavoriteToggled,
    bool? isLoadingCategories,
    List<Category>? categories,
    Map<int, Category>? categoryIdToCategory,
    Map<int, Category>? selectedCategoryLevelToCategory,
    Set<AdTypeEnum>? selectedAdTypesFilter,
    AdSortTypeEnum? selectedAdSortTypeFilter,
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
        isWithFilter: isWithFilter ?? this.isWithFilter,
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
        isLoadingCategories: isLoadingCategories ?? this.isLoadingCategories,
        categories: categories ?? this.categories,
        categoryIdToCategory: categoryIdToCategory ?? this.categoryIdToCategory,
        selectedCategoryLevelToCategory:
            selectedCategoryLevelToCategory ?? this.selectedCategoryLevelToCategory,
        selectedAdTypesFilter: selectedAdTypesFilter ?? this.selectedAdTypesFilter,
        selectedAdSortTypeFilter: selectedAdSortTypeFilter ?? this.selectedAdSortTypeFilter,
        selectedAdMinPriceFilter: selectedAdMinPriceFilter ?? this.selectedAdMinPriceFilter,
        selectedAdMaxPriceFilter: selectedAdMaxPriceFilter ?? this.selectedAdMaxPriceFilter,
      );
}