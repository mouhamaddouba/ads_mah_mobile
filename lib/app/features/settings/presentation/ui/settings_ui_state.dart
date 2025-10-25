import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_personal_title_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_user_info_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../auth/domain/entities/auth_user_data.dart';
import '../../core/values/enums/settings_email_step_enum.dart';

@immutable
class SettingsUiState {
  final bool isLoading;
  final AuthUserData userBeforeUpdate;
  final AuthUserData user;
  final SettingsEmailStepEnum emailEditStep;
  final String pincode;
  final bool isSubmitButtonEnabled;
  final bool isEditingMode;
  final bool isSavingUserAccountInformation;
  final bool isSavingUserEmail;
  final bool isSavingUserResidenceLocation;
  final bool isDeletingUser;

  final int sentFromUploadingImage;
  final int totalFromUploadingImage;
  final bool isUploading;

  final AuthUserInfoEnum currentUserInfo;

  const SettingsUiState({
    required this.isLoading,
    required this.userBeforeUpdate,
    required this.user,
    required this.emailEditStep,
    required this.pincode,
    required this.isSubmitButtonEnabled,
    required this.isEditingMode,
    required this.isSavingUserAccountInformation,
    required this.isSavingUserEmail,
    required this.isSavingUserResidenceLocation,
    required this.isDeletingUser,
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
            dateOfBirth: DateTime(
              DateTime.now().year - 20,
              1,
              1,
            ),
            bio: 'initialBio',
            residenceLocation: 'initialResidenceLocation',
          ),
          userBeforeUpdate: AuthUserData.defaultObject().copyWith(
            isOnlineVisible: false,
            personalTitle: AuthPersonalTitleEnum.misses,
            email: 'initialEmail@hotmail.com',
            firstName: 'initialFirstName',
            lastName: 'initialLastName',
            username: 'initialUsername',
            dateOfBirth: DateTime(
              DateTime.now().year - 20,
              1,
              1,
            ),
            bio: 'initialBio',
            residenceLocation: 'initialResidenceLocation',
          ),
          emailEditStep: SettingsEmailStepEnum.values.first,
          pincode: '',
          isSubmitButtonEnabled: false,
          isEditingMode: false,
          isSavingUserAccountInformation: false,
          isSavingUserEmail: false,
          isSavingUserResidenceLocation: false,
          isDeletingUser: false,
          sentFromUploadingImage: 0,
          totalFromUploadingImage: 0,
          isUploading: false,
          currentUserInfo: AuthUserInfoEnum.employee,
        );

  SettingsUiState copyWith({
    bool? isLoading,
    AuthUserData? user,
    AuthUserData? userBeforeUpdate,
    SettingsEmailStepEnum? emailEditStep,
    String? pincode,
    bool? isSubmitButtonEnabled,
    bool? isEditingMode,
    bool? isSavingUserAccountInformation,
    bool? isSavingUserEmail,
    bool? isSavingUserResidenceLocation,
    bool? isDeletingUser,
    int? sentFromUploadingImage,
    int? totalFromUploadingImage,
    bool? isUploading,
    AuthUserInfoEnum? currentUserInfo,
  }) =>
      SettingsUiState(
        isLoading: isLoading ?? this.isLoading,
        user: user ?? this.user,
        userBeforeUpdate: userBeforeUpdate ?? this.userBeforeUpdate,
        emailEditStep: emailEditStep ?? this.emailEditStep,
        pincode: pincode ?? this.pincode,
        isSubmitButtonEnabled: isSubmitButtonEnabled ?? this.isSubmitButtonEnabled,
        isEditingMode: isEditingMode ?? this.isEditingMode,
        isSavingUserAccountInformation: isSavingUserAccountInformation ?? this.isSavingUserAccountInformation,
        isSavingUserEmail: isSavingUserEmail ?? this.isSavingUserEmail,
        isSavingUserResidenceLocation: isSavingUserResidenceLocation ?? this.isSavingUserResidenceLocation,
        isDeletingUser: isDeletingUser ?? this.isDeletingUser,
        sentFromUploadingImage: sentFromUploadingImage ?? this.sentFromUploadingImage,
        totalFromUploadingImage: totalFromUploadingImage ?? this.totalFromUploadingImage,
        isUploading: isUploading ?? this.isUploading,
        currentUserInfo: currentUserInfo ?? this.currentUserInfo,
      );
}