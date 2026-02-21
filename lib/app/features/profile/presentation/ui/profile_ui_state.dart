import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_user_info_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../auth/domain/entities/auth_user_data.dart';
import '../../../generic/location_selector/domain/entities/location_models.dart';

@immutable
class ProfileUiState {
  final bool isLoading;
  final AuthUserData? user;
  final bool isSubmitButtonEnabled;
  final bool isEditingMode;
  final bool isLoggingOut;

  final int sentFromUploadingImage;
  final int totalFromUploadingImage;
  final bool isUploading;
  final bool isDeleting;

  bool get isEditing {
    return isUploading || isDeleting;
  }

  final AuthUserInfoEnum currentUserInfo;
  final LocationSelection? locationSelection;

  const ProfileUiState({
    required this.isLoading,
    required this.user,
    required this.isSubmitButtonEnabled,
    required this.isEditingMode,
    required this.isLoggingOut,
    required this.sentFromUploadingImage,
    required this.totalFromUploadingImage,
    required this.isUploading,
    required this.isDeleting,
    required this.currentUserInfo,
    required this.locationSelection,
  });

  const ProfileUiState.defaultObj()
      : this(
          isLoading: false,
          user: null,
          isSubmitButtonEnabled: false,
          isEditingMode: false,
          isLoggingOut: false,
          sentFromUploadingImage: 0,
          totalFromUploadingImage: 0,
          isUploading: false,
          isDeleting: false,
          currentUserInfo: AuthUserInfoEnum.employee,
          locationSelection: null,
        );

  ProfileUiState copyWith({
    bool? isLoading,
    AuthUserData? user,
    bool? isSubmitButtonEnabled,
    bool? isEditingMode,
    bool? isLoggingOut,
    int? sentFromUploadingImage,
    int? totalFromUploadingImage,
    bool? isUploading,
    bool? isDeleting,
    AuthUserInfoEnum? currentUserInfo,
    LocationSelection? locationSelection,
  }) =>
      ProfileUiState(
        isLoading: isLoading ?? this.isLoading,
        user: user ?? this.user,
        isSubmitButtonEnabled: isSubmitButtonEnabled ?? this.isSubmitButtonEnabled,
        isEditingMode: isEditingMode ?? this.isEditingMode,
        isLoggingOut: isLoggingOut ?? this.isLoggingOut,
        sentFromUploadingImage: sentFromUploadingImage ?? this.sentFromUploadingImage,
        totalFromUploadingImage: totalFromUploadingImage ?? this.totalFromUploadingImage,
        isUploading: isUploading ?? this.isUploading,
        isDeleting: isDeleting ?? this.isDeleting,
        currentUserInfo: currentUserInfo ?? this.currentUserInfo,
        locationSelection: locationSelection ?? this.locationSelection,
      );
}
