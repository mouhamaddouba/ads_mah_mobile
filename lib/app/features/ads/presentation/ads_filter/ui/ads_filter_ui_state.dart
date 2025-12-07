import 'package:flutter/material.dart';

import '../../../domain/entities/ads_filter_data.dart';

@immutable
class AdsFilterUiState {
  final AdsFilterData data;

  const AdsFilterUiState({
    required this.data,
  });

  AdsFilterUiState.defaultObj()
      : this(
          data: AdsFilterData.defaultObj(),
        );

  AdsFilterUiState copyWith({
    AdsFilterData? data,
  }) =>
      AdsFilterUiState(
        data: data ?? this.data,
      );
}