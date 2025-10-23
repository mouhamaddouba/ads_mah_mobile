import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_personal_title_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_user_info_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../auth/domain/entities/auth_user_data.dart';

@immutable
class SettingsUiState {
  final bool isLoading;
  final AuthUserData? user;
  final bool isSubmitButtonEnabled;
  final bool isEditingMode;

  final int sentFromUploadingImage;
  final int totalFromUploadingImage;
  final bool isUploading;

  final AuthUserInfoEnum currentUserInfo;

  const SettingsUiState({
    required this.isLoading,
    required this.user,
    required this.isSubmitButtonEnabled,
    required this.isEditingMode,
    required this.sentFromUploadingImage,
    required this.totalFromUploadingImage,
    required this.isUploading,
    required this.currentUserInfo,
  });

  SettingsUiState.defaultObj()
      : this(
          isLoading: false,
          user: AuthUserData.defaultObject().copyWith(
            isOnlineVisible: false,
            personalTitle: AuthPersonalTitleEnum.misses,
            email: 'initialEmail@hotmail.com',
            firstName: 'initialFirstName',
            lastName: 'initialLastName',
            username: 'initialUsername',
            dateOfBirth: DateTime.now(),
            bio: 'initialBio',
            residenceLocation: 'initialResidenceLocation',
          ),
          isSubmitButtonEnabled: false,
          isEditingMode: false,
          sentFromUploadingImage: 0,
          totalFromUploadingImage: 0,
          isUploading: false,
          currentUserInfo: AuthUserInfoEnum.employee,
        );

  SettingsUiState copyWith({
    bool? isLoading,
    AuthUserData? user,
    bool? isSubmitButtonEnabled,
    bool? isEditingMode,
    int? sentFromUploadingImage,
    int? totalFromUploadingImage,
    bool? isUploading,
    AuthUserInfoEnum? currentUserInfo,
  }) =>
      SettingsUiState(
        isLoading: isLoading ?? this.isLoading,
        user: user ?? this.user,
        isSubmitButtonEnabled: isSubmitButtonEnabled ?? this.isSubmitButtonEnabled,
        isEditingMode: isEditingMode ?? this.isEditingMode,
        sentFromUploadingImage: sentFromUploadingImage ?? this.sentFromUploadingImage,
        totalFromUploadingImage: totalFromUploadingImage ?? this.totalFromUploadingImage,
        isUploading: isUploading ?? this.isUploading,
        currentUserInfo: currentUserInfo ?? this.currentUserInfo,
      );
}