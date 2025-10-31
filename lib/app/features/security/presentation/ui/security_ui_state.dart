import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

@immutable
class SecurityUiState {
  final AuthUserData userBeforeUpdate;
  final AuthUserData user;
  final bool isLoadingUser;
  final bool isChangingPassword;
  final bool isChanging2FA;
  final String currentPassword;
  final bool isCurrentPasswordWrong;
  final bool isCurrentPasswordShown;
  final String newPassword;
  final bool isNewPasswordShown;

  bool get isCurrentPasswordValid => AppValidationUtils.isPasswordValid(
        password: currentPassword,
      );

  bool get isNewPasswordValid => AppValidationUtils.isPasswordValid(
        password: newPassword,
      );

  bool get isDoingOperation => isChangingPassword || isChanging2FA;

  const SecurityUiState({
    required this.userBeforeUpdate,
    required this.user,
    required this.isLoadingUser,
    required this.isChangingPassword,
    required this.isChanging2FA,
    required this.currentPassword,
    required this.isCurrentPasswordWrong,
    required this.isCurrentPasswordShown,
    required this.newPassword,
    required this.isNewPasswordShown,
  });

  SecurityUiState.defaultObj()
      : this(
          userBeforeUpdate: AuthUserData.defaultObject(),
          user: AuthUserData.defaultObject(),
          isLoadingUser: true,
          isChangingPassword: false,
          isChanging2FA: false,
          currentPassword: '',
          isCurrentPasswordWrong: false,
          isCurrentPasswordShown: false,
          newPassword: '',
          isNewPasswordShown: false,
        );

  SecurityUiState copyWith({
    AuthUserData? userBeforeUpdate,
    AuthUserData? user,
    bool? isLoadingUser,
    bool? isChangingPassword,
    bool? isChanging2FA,
    String? currentPassword,
    bool? isCurrentPasswordWrong,
    bool? isCurrentPasswordShown,
    String? newPassword,
    bool? isNewPasswordShown,
  }) =>
      SecurityUiState(
        userBeforeUpdate: userBeforeUpdate ?? this.userBeforeUpdate,
        user: user ?? this.user,
        isLoadingUser: isLoadingUser ?? this.isLoadingUser,
        isChangingPassword: isChangingPassword ?? this.isChangingPassword,
        isChanging2FA: isChanging2FA ?? this.isChanging2FA,
        currentPassword: currentPassword ?? this.currentPassword,
        isCurrentPasswordWrong: isCurrentPasswordWrong ?? this.isCurrentPasswordWrong,
        isCurrentPasswordShown: isCurrentPasswordShown ?? this.isCurrentPasswordShown,
        newPassword: newPassword ?? this.newPassword,
        isNewPasswordShown: isNewPasswordShown ?? this.isNewPasswordShown,
      );
}