import 'package:flutter/material.dart';

import '../view_models/ad_view_model.dart';

@immutable
class AdsUiState {
  final bool isLoadingAdViewModels;
  final List<AdViewModel> viewModels;
  final String title;

  final bool isTogglingFavorite;
  final int? viewModelIndexBeingFavoriteToggled;

  bool get isDoingOperation => isLoadingAdViewModels;

  const AdsUiState({
    required this.isLoadingAdViewModels,
    required this.viewModels,
    required this.title,
    required this.isTogglingFavorite,
    required this.viewModelIndexBeingFavoriteToggled,
  });

  AdsUiState.defaultObj()
      : this(
          isLoadingAdViewModels: true,
          viewModels: AdViewModel.defaultObj().mockData,
          title: '',
          isTogglingFavorite: false,
          viewModelIndexBeingFavoriteToggled: null,
        );

  AdsUiState copyWith({
    bool? isLoadingAdViewModels,
    List<AdViewModel>? viewModels,
    String? title,
    bool? isTogglingFavorite,
    int? viewModelIndexBeingFavoriteToggled,
  }) =>
      AdsUiState(
        isLoadingAdViewModels: isLoadingAdViewModels ?? this.isLoadingAdViewModels,
        viewModels: viewModels ?? this.viewModels,
        title: title ?? this.title,
        isTogglingFavorite: isTogglingFavorite ?? this.isTogglingFavorite,
        viewModelIndexBeingFavoriteToggled:
            viewModelIndexBeingFavoriteToggled ?? this.viewModelIndexBeingFavoriteToggled,
      );
}