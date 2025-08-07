import 'package:flutter/cupertino.dart';

@immutable
class ResetPasswordUiState {
  final bool isResettingPassword;
  final bool isResendingCode;

  final bool isNewPasswordShown;
  final bool isConfirmPasswordShown;

  final String confirmationCode;
  final String newPassword;
  final String confirmPassword;

  final String phoneNumberOrEmail;

  final int remainingSeconds;

  const ResetPasswordUiState({
    required this.isResettingPassword,
    required this.isResendingCode,
    required this.isNewPasswordShown,
    required this.isConfirmPasswordShown,
    required this.confirmationCode,
    required this.newPassword,
    required this.confirmPassword,
    required this.phoneNumberOrEmail,
    required this.remainingSeconds,
  });

  const ResetPasswordUiState.defaultObj()
      : this(
          isResettingPassword: false,
          isResendingCode: false,
          isNewPasswordShown: false,
          isConfirmPasswordShown: false,
          confirmationCode: '',
          newPassword: '',
          confirmPassword: '',
          phoneNumberOrEmail: '',
          remainingSeconds: 120,
        );

  ResetPasswordUiState copyWith({
    bool? isResettingPassword,
    bool? isResendingCode,
    bool? isNewPasswordShown,
    bool? isConfirmPasswordShown,
    String? confirmationCode,
    String? newPassword,
    String? confirmPassword,
    String? phoneNumberOrEmail,
    int? remainingSeconds,
  }) =>
      ResetPasswordUiState(
        isResettingPassword: isResettingPassword ?? this.isResettingPassword,
        isResendingCode: isResendingCode ?? this.isResendingCode,
        isNewPasswordShown: isNewPasswordShown ?? this.isNewPasswordShown,
        isConfirmPasswordShown: isConfirmPasswordShown ?? this.isConfirmPasswordShown,
        confirmationCode: confirmationCode ?? this.confirmationCode,
        newPassword: newPassword ?? this.newPassword,
        confirmPassword: confirmPassword ?? this.confirmPassword,
        phoneNumberOrEmail: phoneNumberOrEmail ?? this.phoneNumberOrEmail,
        remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      );
}
