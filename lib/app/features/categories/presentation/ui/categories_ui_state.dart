import 'package:flutter/material.dart';

import '../view_models/category_view_model.dart';

@immutable
class CategoriesUiState {
  final bool isLoadingCategoryViewModels;
  final List<CategoryViewModel> viewModels;

  bool get isDoingOperation => isLoadingCategoryViewModels;

  const CategoriesUiState({
    required this.isLoadingCategoryViewModels,
    required this.viewModels,
  });

  CategoriesUiState.defaultObj()
      : this(
          isLoadingCategoryViewModels: true,
          viewModels: CategoryViewModel.defaultObj().mockData,
        );

  CategoriesUiState copyWith({
    bool? isLoadingCategoryViewModels,
    List<CategoryViewModel>? viewModels,
  }) =>
      CategoriesUiState(
        isLoadingCategoryViewModels: isLoadingCategoryViewModels ?? this.isLoadingCategoryViewModels,
        viewModels: viewModels ?? this.viewModels,
      );
}