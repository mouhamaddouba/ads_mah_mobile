import 'package:flutter/widgets.dart';

import '../../../core/values/enums/auth_forgot_password_step_enum.dart';

@immutable
class ForgotPasswordUiState {
  final AuthForgotPasswordStepEnum step;
  final bool isLoading;
  final bool isSendingPincode;
  final String phoneNumberOrEmail;
  final bool isPhoneNumberOrEmailValid;
  final bool isConfirmingEmail;
  final bool isEmailConfirmed;
  final bool isCodeResendTimerActive;
  final int remainingCodeResendTimerSeconds;
  final String pincode;
  final String newPassword;
  final String newPasswordConfirm;
  final bool isNewPasswordValid;
  final bool isNewPasswordRepeatedCorrectly;
  final int newPasswordStrength;
  final bool isResettingPassword;
  final bool isNewPasswordShown;
  final bool isNewPasswordConfirmShown;

  const ForgotPasswordUiState({
    required this.step,
    required this.isLoading,
    required this.isSendingPincode,
    required this.phoneNumberOrEmail,
    required this.isPhoneNumberOrEmailValid,
    required this.isConfirmingEmail,
    required this.isEmailConfirmed,
    required this.isCodeResendTimerActive,
    required this.remainingCodeResendTimerSeconds,
    required this.pincode,
    required this.newPassword,
    required this.newPasswordConfirm,
    required this.isNewPasswordValid,
    required this.isNewPasswordRepeatedCorrectly,
    required this.newPasswordStrength,
    required this.isResettingPassword,
    required this.isNewPasswordShown,
    required this.isNewPasswordConfirmShown,
  });

  ForgotPasswordUiState.defaultObj()
      : this(
          step: AuthForgotPasswordStepEnum.values.first,
          isLoading: false,
          isSendingPincode: false,
          phoneNumberOrEmail: '',
          isPhoneNumberOrEmailValid: false,
          isConfirmingEmail: false,
          isEmailConfirmed: false,
          isCodeResendTimerActive: false,
          remainingCodeResendTimerSeconds: 0,
          pincode: '',
          newPassword: '',
          newPasswordConfirm: '',
          isNewPasswordValid: false,
          isNewPasswordRepeatedCorrectly: false,
          newPasswordStrength: 0,
          isResettingPassword: false,
          isNewPasswordShown: false,
          isNewPasswordConfirmShown: false,
        );

  ForgotPasswordUiState copyWith({
    AuthForgotPasswordStepEnum? step,
    bool? isLoading,
    bool? isSendingPincode,
    String? phoneNumberOrEmail,
    bool? isPhoneNumberOrEmailValid,
    bool? isConfirmingEmail,
    bool? isEmailConfirmed,
    bool? isCodeResendTimerActive,
    int? remainingCodeResendTimerSeconds,
    String? pincode,
    String? newPassword,
    String? newPasswordConfirm,
    bool? isNewPasswordValid,
    bool? isNewPasswordRepeatedCorrectly,
    int? newPasswordStrength,
    bool? isResettingPassword,
    bool? isNewPasswordShown,
    bool? isNewPasswordConfirmShown,
  }) =>
      ForgotPasswordUiState(
        step: step ?? this.step,
        isLoading: isLoading ?? this.isLoading,
        isSendingPincode: isSendingPincode ?? this.isSendingPincode,
        phoneNumberOrEmail: phoneNumberOrEmail ?? this.phoneNumberOrEmail,
        isPhoneNumberOrEmailValid: isPhoneNumberOrEmailValid ?? this.isPhoneNumberOrEmailValid,
        isConfirmingEmail: isConfirmingEmail ?? this.isConfirmingEmail,
        isEmailConfirmed: isEmailConfirmed ?? this.isEmailConfirmed,
        isCodeResendTimerActive: isCodeResendTimerActive ?? this.isCodeResendTimerActive,
        remainingCodeResendTimerSeconds: remainingCodeResendTimerSeconds ?? this.remainingCodeResendTimerSeconds,
        pincode: pincode ?? this.pincode,
        newPassword: newPassword ?? this.newPassword,
        newPasswordConfirm: newPasswordConfirm ?? this.newPasswordConfirm,
        isNewPasswordValid: isNewPasswordValid ?? this.isNewPasswordValid,
        isNewPasswordRepeatedCorrectly: isNewPasswordRepeatedCorrectly ?? this.isNewPasswordRepeatedCorrectly,
        newPasswordStrength: newPasswordStrength ?? this.newPasswordStrength,
        isResettingPassword: isResettingPassword ?? this.isResettingPassword,
        isNewPasswordShown: isNewPasswordShown ?? this.isNewPasswordShown,
        isNewPasswordConfirmShown: isNewPasswordConfirmShown ?? this.isNewPasswordConfirmShown,
      );
}