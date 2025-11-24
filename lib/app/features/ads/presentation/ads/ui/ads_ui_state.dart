import 'package:flutter/material.dart';

import '../view_models/ad_view_model.dart';

@immutable
class AdsUiState {
  final bool isLoadingAdViewModels;
  final List<AdViewModel> viewModels;
  final bool isVertical;
  final bool isWithBoostsTags;
  final bool isWithFavorite;
  final bool isWithGoToSearch;
  final String title;

  final Set<int> currentAdIdsBeingFavoriteToggled;

  bool get isDoingOperation => isLoadingAdViewModels;

  const AdsUiState({
    required this.isLoadingAdViewModels,
    required this.viewModels,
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
          viewModels: AdViewModel.defaultObj().mockData,
          isVertical: false,
          isWithBoostsTags: false,
          isWithFavorite: false,
          isWithGoToSearch: true,
          title: '',
          currentAdIdsBeingFavoriteToggled: {},
        );

  AdsUiState copyWith({
    bool? isLoadingAdViewModels,
    List<AdViewModel>? viewModels,
    bool? isVertical,
    bool? isWithBoostsTags,
    bool? isWithFavorite,
    bool? isWithGoToSearch,
    String? title,
    Set<int>? currentAdIdsBeingFavoriteToggled,
  }) =>
      AdsUiState(
        isLoadingAdViewModels: isLoadingAdViewModels ?? this.isLoadingAdViewModels,
        viewModels: viewModels ?? this.viewModels,
        isVertical: isVertical ?? this.isVertical,
        isWithBoostsTags: isWithBoostsTags ?? this.isWithBoostsTags,
        isWithFavorite: isWithFavorite ?? this.isWithFavorite,
        isWithGoToSearch: isWithGoToSearch ?? this.isWithGoToSearch,
        title: title ?? this.title,
        currentAdIdsBeingFavoriteToggled:
            currentAdIdsBeingFavoriteToggled ?? this.currentAdIdsBeingFavoriteToggled,
      );
}