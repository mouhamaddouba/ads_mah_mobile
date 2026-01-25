import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:flutter/material.dart';

import '../../../../chat/domain/entities/chat.dart';
import '../view_models/ad_details_view_model.dart';

@immutable
class AdDetailsUiState {
  final AuthUserData? currentUser;
  final bool isLoadingAdDetailsViewModel;
  final bool isFailedLoading;
  final AdDetailsViewModel viewModel;
  final bool isAdBeingFavoriteToggled;
  final bool isAdBeingStatusToggled;
  final bool isAdBeingDeleted;

  final bool isFetchingChat;
  final Chat? chat;

  bool get isDoingManageAdOperation {
    return isAdBeingStatusToggled || isAdBeingDeleted;
  }

  const AdDetailsUiState({
    required this.currentUser,
    required this.isLoadingAdDetailsViewModel,
    required this.isFailedLoading,
    required this.viewModel,
    required this.isAdBeingFavoriteToggled,
    required this.isAdBeingStatusToggled,
    required this.isAdBeingDeleted,
    required this.isFetchingChat,
    required this.chat,
  });

  AdDetailsUiState.defaultObj()
      : this(
          currentUser: null,
          isLoadingAdDetailsViewModel: true,
          isFailedLoading: false,
          viewModel: AdDetailsViewModel.defaultObj(),
          isAdBeingFavoriteToggled: false,
          isAdBeingStatusToggled: false,
          isAdBeingDeleted: false,
          isFetchingChat: false,
          chat: null,
        );

  AdDetailsUiState copyWith({
    AuthUserData? currentUser,
    bool? isLoadingAdDetailsViewModel,
    bool? isFailedLoading,
    AdDetailsViewModel? viewModel,
    bool? isAdBeingFavoriteToggled,
    bool? isAdBeingStatusToggled,
    bool? isAdBeingDeleted,
    bool? isFetchingChat,
    Chat? chat,
  }) =>
      AdDetailsUiState(
        currentUser: currentUser ?? this.currentUser,
        isLoadingAdDetailsViewModel: isLoadingAdDetailsViewModel ?? this.isLoadingAdDetailsViewModel,
        isFailedLoading: isFailedLoading ?? this.isFailedLoading,
        viewModel: viewModel ?? this.viewModel,
        isAdBeingFavoriteToggled: isAdBeingFavoriteToggled ?? this.isAdBeingFavoriteToggled,
        isAdBeingStatusToggled: isAdBeingStatusToggled ?? this.isAdBeingStatusToggled,
        isAdBeingDeleted: isAdBeingDeleted ?? this.isAdBeingDeleted,
        isFetchingChat: isFetchingChat ?? this.isFetchingChat,
        chat: chat ?? this.chat,
      );
}
