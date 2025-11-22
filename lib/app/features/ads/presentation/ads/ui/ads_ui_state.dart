import 'package:flutter/material.dart';

import '../view_models/ad_view_model.dart';

@immutable
class AdsUiState {
  final bool isLoadingAdViewModels;
  final List<AdViewModel> viewModels;
  final String title;
  final bool isWithGoToSearch;

  final Set<int> currentAdIdsBeingFavoriteToggled;

  bool get isDoingOperation => isLoadingAdViewModels;

  const AdsUiState({
    required this.isLoadingAdViewModels,
    required this.viewModels,
    required this.title,
    required this.isWithGoToSearch,
    required this.currentAdIdsBeingFavoriteToggled,
  });

  AdsUiState.defaultObj()
      : this(
          isLoadingAdViewModels: true,
          viewModels: AdViewModel.defaultObj().mockData,
          title: '',
          isWithGoToSearch: true,
          currentAdIdsBeingFavoriteToggled: {},
        );

  AdsUiState copyWith({
    bool? isLoadingAdViewModels,
    List<AdViewModel>? viewModels,
    String? title,
    bool? isWithGoToSearch,
    Set<int>? currentAdIdsBeingFavoriteToggled,
  }) =>
      AdsUiState(
        isLoadingAdViewModels: isLoadingAdViewModels ?? this.isLoadingAdViewModels,
        viewModels: viewModels ?? this.viewModels,
        title: title ?? this.title,
        isWithGoToSearch: isWithGoToSearch ?? this.isWithGoToSearch,
        currentAdIdsBeingFavoriteToggled:
            currentAdIdsBeingFavoriteToggled ?? this.currentAdIdsBeingFavoriteToggled,
      );
}