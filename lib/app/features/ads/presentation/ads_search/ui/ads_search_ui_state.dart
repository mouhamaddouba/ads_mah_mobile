import 'package:flutter/material.dart';

@immutable
class AdsSearchUiState {
  final bool isLoadingFilteredAds;

  bool get isLoading => isLoadingFilteredAds;

  const AdsSearchUiState({
    required this.isLoadingFilteredAds,
  });

  const AdsSearchUiState.defaultObj()
      : this(
          isLoadingFilteredAds: true,
        );

  AdsSearchUiState copyWith({
    bool? isLoadingFilteredAds,
  }) =>
      AdsSearchUiState(
        isLoadingFilteredAds: isLoadingFilteredAds ?? this.isLoadingFilteredAds,
      );
}