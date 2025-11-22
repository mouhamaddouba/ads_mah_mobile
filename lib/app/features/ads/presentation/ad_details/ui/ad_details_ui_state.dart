import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:flutter/material.dart';

import '../../../core/values/enums/ad_details/ad_details_complaint_step_enum.dart';
import '../view_models/ad_details_view_model.dart';

@immutable
class AdDetailsUiState {
  final AuthUserData? currentUser;
  final bool isLoadingAdDetailsViewModel;
  final AdDetailsViewModel viewModel;
  final bool isAdBeingFavoriteToggled;
  final bool isAdFavorited;
  final AdDetailsComplaintStepEnum complaintStep;

  bool get isDoingOperation => isLoadingAdDetailsViewModel;

  const AdDetailsUiState({
    required this.currentUser,
    required this.isLoadingAdDetailsViewModel,
    required this.viewModel,
    required this.isAdBeingFavoriteToggled,
    required this.isAdFavorited,
    required this.complaintStep,
  });

  AdDetailsUiState.defaultObj()
      : this(
          currentUser: null,
          isLoadingAdDetailsViewModel: true,
          viewModel: AdDetailsViewModel.defaultObj(),
          isAdBeingFavoriteToggled: false,
          isAdFavorited: false,
          complaintStep: AdDetailsComplaintStepEnum.values.first,
        );

  AdDetailsUiState copyWith({
    AuthUserData? currentUser,
    bool? isLoadingAdDetailsViewModel,
    AdDetailsViewModel? viewModel,
    bool? isAdBeingFavoriteToggled,
    bool? isAdFavorited,
    AdDetailsComplaintStepEnum? complaintStep,
  }) =>
      AdDetailsUiState(
        currentUser: currentUser ?? this.currentUser,
        isLoadingAdDetailsViewModel: isLoadingAdDetailsViewModel ?? this.isLoadingAdDetailsViewModel,
        viewModel: viewModel ?? this.viewModel,
        isAdBeingFavoriteToggled: isAdBeingFavoriteToggled ?? this.isAdBeingFavoriteToggled,
        isAdFavorited: isAdFavorited ?? this.isAdFavorited,
        complaintStep: complaintStep ?? this.complaintStep,
      );
}