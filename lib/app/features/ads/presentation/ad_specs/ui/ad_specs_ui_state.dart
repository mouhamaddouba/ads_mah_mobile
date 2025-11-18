import 'package:flutter/material.dart';

import '../view_models/ad_spec_view_model.dart';

@immutable
class AdSpecsUiState {
  final bool isLoadingAdSpecViewModels;
  final List<AdSpecViewModel> viewModels;

  bool get isDoingOperation => isLoadingAdSpecViewModels;

  const AdSpecsUiState({
    required this.isLoadingAdSpecViewModels,
    required this.viewModels,
  });

  AdSpecsUiState.defaultObj()
      : this(
          isLoadingAdSpecViewModels: true,
          viewModels: AdSpecViewModel.defaultObj().mockData,
        );

  AdSpecsUiState copyWith({
    bool? isLoadingAdSpecViewModels,
    List<AdSpecViewModel>? viewModels,
  }) =>
      AdSpecsUiState(
        isLoadingAdSpecViewModels: isLoadingAdSpecViewModels ?? this.isLoadingAdSpecViewModels,
        viewModels: viewModels ?? this.viewModels,
      );
}