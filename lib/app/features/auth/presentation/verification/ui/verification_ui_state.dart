import 'dart:async';

import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_one_time_password_purpose_enum.dart';
import 'package:flutter/widgets.dart';

@immutable
class VerificationUiState {
  final Timer? timer;

  final bool isSendingPinCode;
  final bool isPinCodeSent;
  final bool isVerifyingEmail;
  final bool isEmailVerified;
  final bool isCodeResendTimerActive;
  final int remainingCodeResendTimerSeconds;
  final String pinCode;

  final String email;
  final bool isMessageWithCheckSpam;
  final AuthOneTimePasswordPurposeEnum purpose;
  final int resendSeconds;
  final void Function()? onCodeSent;
  final void Function()? onCodeNotSent;
  final void Function(
    String pinCode,
  )? onVerified;
  final void Function()? onNotVerified;
  final void Function()? onBack;

  const VerificationUiState({
    required this.timer,
    required this.isSendingPinCode,
    required this.isPinCodeSent,
    required this.isVerifyingEmail,
    required this.isEmailVerified,
    required this.isCodeResendTimerActive,
    required this.remainingCodeResendTimerSeconds,
    required this.pinCode,
    required this.email,
    required this.isMessageWithCheckSpam,
    required this.purpose,
    required this.resendSeconds,
    required this.onCodeSent,
    required this.onCodeNotSent,
    required this.onVerified,
    required this.onNotVerified,
    required this.onBack,
  });

  VerificationUiState.defaultObj()
      : this(
          timer: null,
          isSendingPinCode: true,
          isPinCodeSent: false,
          isVerifyingEmail: false,
          isEmailVerified: false,
          isCodeResendTimerActive: false,
          remainingCodeResendTimerSeconds: 0,
          pinCode: '',
          email: '',
          isMessageWithCheckSpam: true,
          purpose: AuthOneTimePasswordPurposeEnum.values.first,
          resendSeconds: 0,
          onCodeSent: null,
          onCodeNotSent: null,
          onVerified: null,
          onNotVerified: null,
          onBack: null,
        );

  VerificationUiState copyWith({
    Timer? timer,
    bool? isSendingPinCode,
    bool? isPinCodeSent,
    bool? isVerifyingEmail,
    bool? isEmailVerified,
    bool? isCodeResendTimerActive,
    int? remainingCodeResendTimerSeconds,
    String? pinCode,
    String? email,
    bool? isMessageWithCheckSpam,
    AuthOneTimePasswordPurposeEnum? purpose,
    int? resendSeconds,
    void Function()? onCodeSent,
    void Function()? onCodeNotSent,
    void Function(
      String pinCode,
    )? onVerified,
    void Function()? onNotVerified,
    void Function()? onBack,
  }) =>
      VerificationUiState(
        timer: timer ?? this.timer,
        isSendingPinCode: isSendingPinCode ?? this.isSendingPinCode,
        isPinCodeSent: isPinCodeSent ?? this.isPinCodeSent,
        isVerifyingEmail: isVerifyingEmail ?? this.isVerifyingEmail,
        isEmailVerified: isEmailVerified ?? this.isEmailVerified,
        isCodeResendTimerActive: isCodeResendTimerActive ?? this.isCodeResendTimerActive,
        remainingCodeResendTimerSeconds:
            remainingCodeResendTimerSeconds ?? this.remainingCodeResendTimerSeconds,
        pinCode: pinCode ?? this.pinCode,
        email: email ?? this.email,
        isMessageWithCheckSpam: isMessageWithCheckSpam ?? this.isMessageWithCheckSpam,
        purpose: purpose ?? this.purpose,
        resendSeconds: resendSeconds ?? this.resendSeconds,
        onCodeSent: onCodeSent ?? this.onCodeSent,
        onCodeNotSent: onCodeNotSent ?? this.onCodeNotSent,
        onVerified: onVerified ?? this.onVerified,
        onNotVerified: onNotVerified ?? this.onNotVerified,
        onBack: onBack ?? this.onBack,
      );
}