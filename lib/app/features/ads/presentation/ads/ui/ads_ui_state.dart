import 'package:ads_mah_mobile/app/features/ads/presentation/ads/view_models/ad_view_model.dart';
import 'package:flutter/material.dart';

@immutable
class AdsUiState {
  final bool isLoadingCategories;
  final List<AdViewModel> viewModels;

  bool get isDoingOperation => isLoadingCategories;

  const AdsUiState({
    required this.isLoadingCategories,
    required this.viewModels,
  });

  AdsUiState.defaultObj()
      : this(
          isLoadingCategories: false,
          viewModels: AdViewModel.defaultObj().mockData,
        );

  AdsUiState copyWith({
    bool? isLoadingCategories,
    List<AdViewModel>? viewModels,
  }) =>
      AdsUiState(
        isLoadingCategories: isLoadingCategories ?? this.isLoadingCategories,
        viewModels: viewModels ?? this.viewModels,
      );
}