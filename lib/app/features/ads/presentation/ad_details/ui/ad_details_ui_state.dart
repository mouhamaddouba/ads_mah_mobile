import 'package:flutter/material.dart';

import '../view_models/ad_details_view_model.dart';

@immutable
class AdDetailsUiState {
  final bool isLoadingAdDetailsViewModel;
  final AdDetailsViewModel viewModel;

  bool get isDoingOperation => isLoadingAdDetailsViewModel;

  const AdDetailsUiState({
    required this.isLoadingAdDetailsViewModel,
    required this.viewModel,
  });

  AdDetailsUiState.defaultObj()
      : this(
          isLoadingAdDetailsViewModel: true,
          viewModel: AdDetailsViewModel.defaultObj(),
        );

  AdDetailsUiState copyWith({
    bool? isLoadingAdDetailsViewModel,
    AdDetailsViewModel? viewModel,
  }) =>
      AdDetailsUiState(
        isLoadingAdDetailsViewModel: isLoadingAdDetailsViewModel ?? this.isLoadingAdDetailsViewModel,
        viewModel: viewModel ?? this.viewModel,
      );
}