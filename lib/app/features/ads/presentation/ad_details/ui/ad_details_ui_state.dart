import 'package:flutter/material.dart';

import '../../../domain/entities/ad.dart';

@immutable
class AdDetailsUiState {
  final bool isLoadingAdViewModels;
  final Ad ad;

  bool get isDoingOperation => isLoadingAdViewModels;

  const AdDetailsUiState({
    required this.isLoadingAdViewModels,
    required this.ad,
  });

  AdDetailsUiState.defaultObj()
      : this(
          isLoadingAdViewModels: true,
          ad: Ad.defaultObj(),
        );

  AdDetailsUiState copyWith({
    bool? isLoadingAdViewModels,
    Ad? ad,
  }) =>
      AdDetailsUiState(
        isLoadingAdViewModels: isLoadingAdViewModels ?? this.isLoadingAdViewModels,
        ad: ad ?? this.ad,
      );
}