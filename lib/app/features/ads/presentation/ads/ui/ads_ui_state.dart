import 'package:flutter/material.dart';

import '../../../core/values/enums/ad_sort_type_enum.dart';
import '../../../core/values/enums/ad_widget_variation_enum.dart';
import '../view_models/ad_view_model.dart';

@immutable
class AdsUiState {
  final bool isLoadingAdViewModels;
  final AdSortTypeEnum sortType;
  final String searchText;
  final String categoryFilter;
  final List<AdViewModel> viewModels;
  final List<AdViewModel> filteredViewModels;
  final AdWidgetVariationEnum widgetVariation;
  final bool isWithAdTitleSearch;
  final bool isWithSort;
  final bool isWithFilter;
  final bool isWithCategoryTitleFilter;
  final bool isWithLocationFilter;
  final bool isWithBoostsTags;
  final bool isWithFavorite;
  final bool isWithGoToSearch;
  final String title;
  final bool isShowOnlyFavorited;

  final Set<int> currentAdIdsBeingFavoriteToggled;

  bool get isDoingOperation => isLoadingAdViewModels;

  const AdsUiState({
    required this.isLoadingAdViewModels,
    required this.sortType,
    required this.searchText,
    required this.categoryFilter,
    required this.viewModels,
    required this.filteredViewModels,
    required this.widgetVariation,
    required this.isWithAdTitleSearch,
    required this.isWithSort,
    required this.isWithFilter,
    required this.isWithCategoryTitleFilter,
    required this.isWithLocationFilter,
    required this.isWithBoostsTags,
    required this.isWithFavorite,
    required this.isWithGoToSearch,
    required this.title,
    required this.isShowOnlyFavorited,
    required this.currentAdIdsBeingFavoriteToggled,
  });

  AdsUiState.defaultObj()
      : this(
    isLoadingAdViewModels: true,
    sortType: AdSortTypeEnum.values.first,
    searchText: '',
    categoryFilter: '',
    viewModels: AdViewModel
        .defaultObj()
        .mockData,
    filteredViewModels: AdViewModel
        .defaultObj()
        .mockData,
    widgetVariation: AdWidgetVariationEnum.horizontal,
    isWithAdTitleSearch: false,
    isWithSort: false,
    isWithFilter: false,
    isWithCategoryTitleFilter: false,
    isWithLocationFilter: false,
    isWithBoostsTags: false,
    isWithFavorite: false,
    isWithGoToSearch: true,
    title: '',
    isShowOnlyFavorited: false,
    currentAdIdsBeingFavoriteToggled: {},
  );

  AdsUiState copyWith({
    bool? isLoadingAdViewModels,
    AdSortTypeEnum? sortType,
    String? searchText,
    String? categoryFilter,
    List<AdViewModel>? viewModels,
    List<AdViewModel>? filteredViewModels,
    AdWidgetVariationEnum? widgetVariation,
    bool? isWithAdTitleSearch,
    bool? isWithSort,
    bool? isWithFilter,
    bool? isWithCategoryTitleFilter,
    bool? isWithLocationFilter,
    bool? isWithBoostsTags,
    bool? isWithFavorite,
    bool? isWithGoToSearch,
    String? title,
    bool? isShowOnlyFavorited,
    Set<int>? currentAdIdsBeingFavoriteToggled,
  }) =>
      AdsUiState(
        isLoadingAdViewModels: isLoadingAdViewModels ?? this.isLoadingAdViewModels,
        sortType: sortType ?? this.sortType,
        searchText: searchText ?? this.searchText,
        categoryFilter: categoryFilter ?? this.categoryFilter,
        viewModels: viewModels ?? this.viewModels,
        filteredViewModels: filteredViewModels ?? this.filteredViewModels,
        widgetVariation: widgetVariation ?? this.widgetVariation,
        isWithAdTitleSearch: isWithAdTitleSearch ?? this.isWithAdTitleSearch,
        isWithSort: isWithSort ?? this.isWithSort,
        isWithFilter: isWithFilter ?? this.isWithFilter,
        isWithCategoryTitleFilter: isWithCategoryTitleFilter ?? this.isWithCategoryTitleFilter,
        isWithLocationFilter: isWithLocationFilter ?? this.isWithLocationFilter,
        isWithBoostsTags: isWithBoostsTags ?? this.isWithBoostsTags,
        isWithFavorite: isWithFavorite ?? this.isWithFavorite,
        isWithGoToSearch: isWithGoToSearch ?? this.isWithGoToSearch,
        title: title ?? this.title,
        isShowOnlyFavorited: isShowOnlyFavorited ?? this.isShowOnlyFavorited,
        currentAdIdsBeingFavoriteToggled:
        currentAdIdsBeingFavoriteToggled ?? this.currentAdIdsBeingFavoriteToggled,
      );
}