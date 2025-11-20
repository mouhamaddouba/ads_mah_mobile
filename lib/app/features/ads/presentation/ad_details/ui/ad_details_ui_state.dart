import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:flutter/material.dart';

import '../view_models/ad_details_view_model.dart';

@immutable
class AdDetailsUiState {
  final AuthUserData? currentUser;
  final bool isLoadingAdDetailsViewModel;
  final AdDetailsViewModel viewModel;
  final bool isAdBeingFavoriteToggled;
  final bool isAdFavorited;

  bool get isDoingOperation => isLoadingAdDetailsViewModel;

  const AdDetailsUiState({
    required this.currentUser,
    required this.isLoadingAdDetailsViewModel,
    required this.viewModel,
    required this.isAdBeingFavoriteToggled,
    required this.isAdFavorited,
  });

  AdDetailsUiState.defaultObj()
      : this(
          currentUser: null,
          isLoadingAdDetailsViewModel: true,
          viewModel: AdDetailsViewModel.defaultObj(),
          isAdBeingFavoriteToggled: false,
          isAdFavorited: false,
        );

  AdDetailsUiState copyWith({
    AuthUserData? currentUser,
    bool? isLoadingAdDetailsViewModel,
    AdDetailsViewModel? viewModel,
    bool? isAdBeingFavoriteToggled,
    bool? isAdFavorited,
  }) =>
      AdDetailsUiState(
        currentUser: currentUser ?? this.currentUser,
        isLoadingAdDetailsViewModel: isLoadingAdDetailsViewModel ?? this.isLoadingAdDetailsViewModel,
        viewModel: viewModel ?? this.viewModel,
        isAdBeingFavoriteToggled: isAdBeingFavoriteToggled ?? this.isAdBeingFavoriteToggled,
        isAdFavorited: isAdFavorited ?? this.isAdFavorited,
      );
}