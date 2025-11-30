import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:ads_mah_mobile/app/features/devices/domain/entities/device.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/values/enums/security_two_factor_authentication_step_enum.dart';

@immutable
class SecurityUiState {
  // final AuthUserData userBeforeUpdate;
  final AuthUserData user;
  final bool isLoadingUser;
  final bool isChangingPassword;
  final bool isChangingTwoFactorAuthentication;
  final String currentPassword;
  final bool isCurrentPasswordWrong;
  final bool isCurrentPasswordShown;
  final String newPassword;
  final bool isNewPasswordShown;
  final SecurityTwoFactorAuthenticationStepEnum twoFactorAuthStep;
  final String pinCode;
  final bool isLoadingConnectedDevices;
  final int? connectedDeviceIdBeingDeleted;
  final List<Device> connectedDevices;

  Color get passwordLastUpdatedSinceColor => AppColors.green02;

  IconData get passwordLastUpdatedSinceIcon => Icons.verified_user;

  Color get twoFactorAuthenticationEnabledColor =>
      user.isTwoFactorAuthEnabled ? AppColors.green02 : AppColors.red02;

  IconData get twoFactorAuthenticationEnabledIcon =>
      user.isTwoFactorAuthEnabled ? Icons.verified_user : Icons.gpp_bad;

  int get accountProtectionLevel {
    int level = 1;
    if (user.isTwoFactorAuthEnabled) {
      level++;
    }
    // TODO: Change later if date format is fixed from api to handle dates properly
    // if (user.passwordUpdatedAt) {
    //   level++;
    // }
    level++;
    return level;
  }

  Color get accountProtectionLevelColor => switch (accountProtectionLevel) {
        1 => AppColors.red02,
        2 => AppColors.yellow01,
        3 => AppColors.green02,
        int() => AppColors.orange01,
      };

  IconData get accountProtectionLevelIcon => Icons.verified_user;

  bool get isCurrentPasswordValid => AppValidationUtils.isPasswordValid(
        password: currentPassword,
      );

  bool get isNewPasswordValid => AppValidationUtils.isPasswordValid(
        password: newPassword,
      );

  bool get isDoingOperation =>
      isChangingPassword || isChangingTwoFactorAuthentication || isLoadingConnectedDevices;

  String get formattedPasswordUpdatedAt {
    final passwordUpdatedAt = user.passwordUpdatedAt;
    final formatted = DateFormat(
      'yyyy-MM-dd',
    ).format(
      passwordUpdatedAt,
    );

    return formatted;
  }

  const SecurityUiState({
    // required this.userBeforeUpdate,
    required this.user,
    required this.isLoadingUser,
    required this.isChangingPassword,
    required this.isChangingTwoFactorAuthentication,
    required this.currentPassword,
    required this.isCurrentPasswordWrong,
    required this.isCurrentPasswordShown,
    required this.newPassword,
    required this.isNewPasswordShown,
    required this.twoFactorAuthStep,
    required this.pinCode,
    required this.isLoadingConnectedDevices,
    required this.connectedDeviceIdBeingDeleted,
    required this.connectedDevices,
  });

  SecurityUiState.defaultObj()
      : this(
          // userBeforeUpdate: AuthUserData.defaultObject(),
          user: AuthUserData.defaultObj(),
          isLoadingUser: true,
          isChangingPassword: false,
          isChangingTwoFactorAuthentication: false,
          currentPassword: '',
          isCurrentPasswordWrong: false,
          isCurrentPasswordShown: false,
          newPassword: '',
          isNewPasswordShown: false,
          twoFactorAuthStep: SecurityTwoFactorAuthenticationStepEnum.values.first,
          pinCode: '',
          isLoadingConnectedDevices: false,
          connectedDeviceIdBeingDeleted: null,
          connectedDevices: [],
        );

  SecurityUiState copyWith({
    // AuthUserData? userBeforeUpdate,
    AuthUserData? user,
    bool? isLoadingUser,
    bool? isChangingPassword,
    bool? isChangingTwoFactorAuthentication,
    String? currentPassword,
    bool? isCurrentPasswordWrong,
    bool? isCurrentPasswordShown,
    String? newPassword,
    bool? isNewPasswordShown,
    SecurityTwoFactorAuthenticationStepEnum? twoFactorAuthStep,
    String? pinCode,
    bool? isLoadingConnectedDevices,
    int? connectedDeviceIdBeingDeleted,
    List<Device>? connectedDevices,
  }) =>
      SecurityUiState(
        // userBeforeUpdate: userBeforeUpdate ?? this.userBeforeUpdate,
        user: user ?? this.user,
        isLoadingUser: isLoadingUser ?? this.isLoadingUser,
        isChangingPassword: isChangingPassword ?? this.isChangingPassword,
        isChangingTwoFactorAuthentication:
            isChangingTwoFactorAuthentication ?? this.isChangingTwoFactorAuthentication,
        currentPassword: currentPassword ?? this.currentPassword,
        isCurrentPasswordWrong: isCurrentPasswordWrong ?? this.isCurrentPasswordWrong,
        isCurrentPasswordShown: isCurrentPasswordShown ?? this.isCurrentPasswordShown,
        newPassword: newPassword ?? this.newPassword,
        isNewPasswordShown: isNewPasswordShown ?? this.isNewPasswordShown,
        twoFactorAuthStep: twoFactorAuthStep ?? this.twoFactorAuthStep,
        pinCode: pinCode ?? this.pinCode,
        isLoadingConnectedDevices: isLoadingConnectedDevices ?? this.isLoadingConnectedDevices,
        connectedDeviceIdBeingDeleted:
            connectedDeviceIdBeingDeleted ?? this.connectedDeviceIdBeingDeleted,
        connectedDevices: connectedDevices ?? this.connectedDevices,
      );
}