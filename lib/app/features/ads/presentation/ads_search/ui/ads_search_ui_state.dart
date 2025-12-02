import 'package:flutter/material.dart';

@immutable
class AdsSearchUiState {
  final bool isLoadingCategories; // Not used

  bool get isLoading => isLoadingCategories;

  const AdsSearchUiState({
    required this.isLoadingCategories,
  });

  const AdsSearchUiState.defaultObj()
      : this(
          isLoadingCategories: false,
        );

  AdsSearchUiState copyWith({
    bool? isLoadingCategories,
  }) =>
      AdsSearchUiState(
        isLoadingCategories: isLoadingCategories ?? this.isLoadingCategories,
      );
}