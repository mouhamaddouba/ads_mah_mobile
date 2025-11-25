import 'package:flutter/material.dart';

import '../../../core/values/enums/ad_sort_type_enum.dart';
import '../view_models/ad_view_model.dart';

@immutable
class AdsUiState {
  final bool isLoadingAdViewModels;
  final AdSortTypeEnum sortType;
  final String searchText;
  final String categoryFilter;
  final List<AdViewModel> viewModels;
  final List<AdViewModel> filteredViewModels;
  final bool isVertical;
  final bool isWithBoostsTags;
  final bool isWithFavorite;
  final bool isWithGoToSearch;
  final String title;

  final Set<int> currentAdIdsBeingFavoriteToggled;

  bool get isDoingOperation => isLoadingAdViewModels;

  const AdsUiState({
    required this.isLoadingAdViewModels,
    required this.sortType,
    required this.searchText,
    required this.categoryFilter,
    required this.viewModels,
    required this.filteredViewModels,
    required this.isVertical,
    required this.isWithBoostsTags,
    required this.isWithFavorite,
    required this.isWithGoToSearch,
    required this.title,
    required this.currentAdIdsBeingFavoriteToggled,
  });

  AdsUiState.defaultObj()
      : this(
          isLoadingAdViewModels: true,
          sortType: AdSortTypeEnum.values.first,
          searchText: '',
          categoryFilter: '',
          viewModels: AdViewModel.defaultObj().mockData,
          filteredViewModels: AdViewModel.defaultObj().mockData,
          isVertical: false,
          isWithBoostsTags: false,
          isWithFavorite: false,
          isWithGoToSearch: true,
          title: '',
          currentAdIdsBeingFavoriteToggled: {},
        );

  AdsUiState copyWith({
    bool? isLoadingAdViewModels,
    AdSortTypeEnum? sortType,
    String? searchText,
    String? categoryFilter,
    List<AdViewModel>? viewModels,
    List<AdViewModel>? filteredViewModels,
    bool? isVertical,
    bool? isWithBoostsTags,
    bool? isWithFavorite,
    bool? isWithGoToSearch,
    String? title,
    Set<int>? currentAdIdsBeingFavoriteToggled,
  }) =>
      AdsUiState(
        isLoadingAdViewModels: isLoadingAdViewModels ?? this.isLoadingAdViewModels,
        sortType: sortType ?? this.sortType,
        searchText: searchText ?? this.searchText,
        categoryFilter: categoryFilter ?? this.categoryFilter,
        viewModels: viewModels ?? this.viewModels,
        filteredViewModels: filteredViewModels ?? this.filteredViewModels,
        isVertical: isVertical ?? this.isVertical,
        isWithBoostsTags: isWithBoostsTags ?? this.isWithBoostsTags,
        isWithFavorite: isWithFavorite ?? this.isWithFavorite,
        isWithGoToSearch: isWithGoToSearch ?? this.isWithGoToSearch,
        title: title ?? this.title,
        currentAdIdsBeingFavoriteToggled:
            currentAdIdsBeingFavoriteToggled ?? this.currentAdIdsBeingFavoriteToggled,
      );
}