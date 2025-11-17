import 'package:flutter/material.dart';

import '../view_models/ad_view_model.dart';

@immutable
class AdsUiState {
  final bool isLoadingAdViewModels;
  final List<AdViewModel> viewModels;

  bool get isDoingOperation => isLoadingAdViewModels;

  const AdsUiState({
    required this.isLoadingAdViewModels,
    required this.viewModels,
  });

  AdsUiState.defaultObj()
      : this(
          isLoadingAdViewModels: true,
          viewModels: AdViewModel.defaultObj().mockData,
        );

  AdsUiState copyWith({
    bool? isLoadingAdViewModels,
    List<AdViewModel>? viewModels,
  }) =>
      AdsUiState(
        isLoadingAdViewModels: isLoadingAdViewModels ?? this.isLoadingAdViewModels,
        viewModels: viewModels ?? this.viewModels,
      );
}