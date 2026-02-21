import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_user_info_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../../core/utils/app_validation_utils.dart';
import '../../../auth/domain/entities/auth_user_data.dart';
import '../../../generic/location_selector/domain/entities/location_models.dart';
import '../../core/values/enums/settings_email_step_enum.dart';

@immutable
class SettingsUiState {
  final bool isLoading;
  final AuthUserData userBeforeUpdate;
  final AuthUserData user;
  final SettingsEmailStepEnum emailEditStep;
  final String pinCode;
  final String newEmail;
  final bool isEditingMode;
  final bool isEditingAccountInformation;
  final bool isEditingEmail;
  final bool isEditingResidenceLocation;
  final bool isEditingOnlineStatusVisibility;
  final bool isDeletingUser;
  final LocationSelection? locationSelection;

  bool get isDoingOperation =>
      isEditingAccountInformation || isEditingEmail || isEditingResidenceLocation || isEditingOnlineStatusVisibility || isDeletingUser;

  bool get isNewEmailValid => AppValidationUtils.isEmailValid(
        email: newEmail,
      );

  final int sentFromUploadingImage;
  final int totalFromUploadingImage;
  final bool isUploading;

  final AuthUserInfoEnum currentUserInfo;

  const SettingsUiState({
    required this.isLoading,
    required this.userBeforeUpdate,
    required this.user,
    required this.emailEditStep,
    required this.pinCode,
    required this.newEmail,
    required this.isEditingMode,
    required this.isEditingAccountInformation,
    required this.isEditingEmail,
    required this.isEditingResidenceLocation,
    required this.isEditingOnlineStatusVisibility,
    required this.isDeletingUser,
    required this.sentFromUploadingImage,
    required this.totalFromUploadingImage,
    required this.isUploading,
    required this.currentUserInfo,
    this.locationSelection,
  });

  SettingsUiState.defaultObj()
      : this(
          isLoading: true,
          user: AuthUserData.defaultObj(),
          userBeforeUpdate: AuthUserData.defaultObj(),
          emailEditStep: SettingsEmailStepEnum.values.first,
          pinCode: '',
          newEmail: '',
          isEditingMode: false,
          isEditingAccountInformation: false,
          isEditingEmail: false,
          isEditingResidenceLocation: false,
          isEditingOnlineStatusVisibility: false,
          isDeletingUser: false,
          sentFromUploadingImage: 0,
          totalFromUploadingImage: 0,
          isUploading: false,
          currentUserInfo: AuthUserInfoEnum.employee,
          locationSelection: null,
        );

  SettingsUiState copyWith({
    bool? isLoading,
    AuthUserData? user,
    AuthUserData? userBeforeUpdate,
    SettingsEmailStepEnum? emailEditStep,
    String? pinCode,
    String? newEmail,
    bool? isEditingMode,
    bool? isEditingAccountInformation,
    bool? isEditingEmail,
    bool? isEditingResidenceLocation,
    bool? isEditingOnlineStatusVisibility,
    bool? isDeletingUser,
    int? sentFromUploadingImage,
    int? totalFromUploadingImage,
    bool? isUploading,
    AuthUserInfoEnum? currentUserInfo,
    LocationSelection? locationSelection,
  }) =>
      SettingsUiState(
        isLoading: isLoading ?? this.isLoading,
        user: user ?? this.user,
        userBeforeUpdate: userBeforeUpdate ?? this.userBeforeUpdate,
        emailEditStep: emailEditStep ?? this.emailEditStep,
        pinCode: pinCode ?? this.pinCode,
        newEmail: newEmail ?? this.newEmail,
        isEditingMode: isEditingMode ?? this.isEditingMode,
        isEditingAccountInformation: isEditingAccountInformation ?? this.isEditingAccountInformation,
        isEditingEmail: isEditingEmail ?? this.isEditingEmail,
        isEditingResidenceLocation: isEditingResidenceLocation ?? this.isEditingResidenceLocation,
        isEditingOnlineStatusVisibility: isEditingOnlineStatusVisibility ?? this.isEditingOnlineStatusVisibility,
        isDeletingUser: isDeletingUser ?? this.isDeletingUser,
        sentFromUploadingImage: sentFromUploadingImage ?? this.sentFromUploadingImage,
        totalFromUploadingImage: totalFromUploadingImage ?? this.totalFromUploadingImage,
        isUploading: isUploading ?? this.isUploading,
        currentUserInfo: currentUserInfo ?? this.currentUserInfo,
        locationSelection: locationSelection ?? this.locationSelection,
      );
}
