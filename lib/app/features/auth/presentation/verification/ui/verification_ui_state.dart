import 'package:flutter/widgets.dart';

@immutable
class VerificationUiState {
  final bool isSendingPincode;
  final bool isVerifyingEmail;
  final bool isEmailVerified;
  final bool isCodeResendTimerActive;
  final int remainingCodeResendTimerSeconds;
  final String pincode;

  const VerificationUiState({
    required this.isSendingPincode,
    required this.isVerifyingEmail,
    required this.isEmailVerified,
    required this.isCodeResendTimerActive,
    required this.remainingCodeResendTimerSeconds,
    required this.pincode,
  });

  const VerificationUiState.defaultObj()
      : this(
    isSendingPincode: false,
    isVerifyingEmail: false,
    isEmailVerified: false,
    isCodeResendTimerActive: false,
    remainingCodeResendTimerSeconds: 0,
    pincode: '',
  );

  VerificationUiState copyWith({
    bool? isSendingPincode,
    bool? isVerifyingEmail,
    bool? isEmailVerified,
    bool? isCodeResendTimerActive,
    int? remainingCodeResendTimerSeconds,
    String? pincode,
  }) =>
      VerificationUiState(
        isSendingPincode: isSendingPincode ?? this.isSendingPincode,
        isVerifyingEmail: isVerifyingEmail ?? this.isVerifyingEmail,
        isEmailVerified: isEmailVerified ?? this.isEmailVerified,
        isCodeResendTimerActive: isCodeResendTimerActive ?? this.isCodeResendTimerActive,
        remainingCodeResendTimerSeconds: remainingCodeResendTimerSeconds ?? this.remainingCodeResendTimerSeconds,
        pincode: pincode ?? this.pincode,
      );
}