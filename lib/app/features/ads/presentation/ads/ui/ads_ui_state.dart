import 'package:ads_mah_mobile/app/features/ads/presentation/ads/view_models/ad_view_model.dart';
import 'package:flutter/material.dart';

import '../../../core/values/enums/ad_status_enum.dart';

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
    viewModels: AdViewModel
        .defaultObj()
        .mockData,
  );

  AdsUiState copyWith({
    int? categoryIdParameter,
    AdStatusEnum? statusParameter,
    bool? isLoadingAdViewModels,
    List<AdViewModel>? viewModels,
  }) =>
      AdsUiState(
        isLoadingAdViewModels: isLoadingAdViewModels ?? this.isLoadingAdViewModels,
        viewModels: viewModels ?? this.viewModels,
      );
}