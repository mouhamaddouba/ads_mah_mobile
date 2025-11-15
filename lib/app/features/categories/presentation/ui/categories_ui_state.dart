import 'package:ads_mah_mobile/app/features/ads/presentation/ads/view_models/ad_view_model.dart';
import 'package:flutter/material.dart';

@immutable
class CategoriesUiState {
  final bool isLoadingCategories;
  final List<AdViewModel> viewModels;

  bool get isDoingOperation => isLoadingCategories;

  const CategoriesUiState({
    required this.isLoadingCategories,
    required this.viewModels,
  });

  CategoriesUiState.defaultObj()
      : this(
          isLoadingCategories: false,
          viewModels: AdViewModel.defaultObj().mockData,
        );

  CategoriesUiState copyWith({
    bool? isLoadingCategories,
    List<AdViewModel>? viewModels,
  }) =>
      CategoriesUiState(
        isLoadingCategories: isLoadingCategories ?? this.isLoadingCategories,
        viewModels: viewModels ?? this.viewModels,
      );
}