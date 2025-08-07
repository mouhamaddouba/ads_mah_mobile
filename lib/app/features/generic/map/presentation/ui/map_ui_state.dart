import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

@immutable
class MapUiState {
  final double locationLongitude;
  final double locationLatitude;

  final bool isLoading;

  const MapUiState({
    required this.locationLongitude,
    required this.locationLatitude,
    required this.isLoading,
  });

  const MapUiState.defaultObj()
      : this(
          locationLongitude: 0.0,
          locationLatitude: 0.0,
          isLoading: true,
        );

  MapUiState copyWith({
    double? locationLongitude,
    double? locationLatitude,
    bool? isLoading,
  }) =>
      MapUiState(
        locationLongitude: locationLongitude ?? this.locationLongitude,
        locationLatitude: locationLatitude ?? this.locationLatitude,
        isLoading: isLoading ?? this.isLoading,
      );
}
