import 'package:flutter/cupertino.dart';

import '../../../core/values/enums/auth_purpose_enum.dart';

@immutable
class ConfirmAccountUiState {
  final AuthOneTimePasswordPurposeEnum purpose;

  final bool isConfirmingEmail;
  final bool isConfirmingPhoneNumber;
  final bool isResendingEmailCode;
  final bool isResendingPhoneNumberCode;

  final bool isEmailConfirmed;
  final bool isPhoneNumberConfirmed;

  final bool emailConfirmationRequired;
  final bool phoneNumberConfirmationRequired;

  final String emailConfirmationCode;
  final String phoneNumberConfirmationCode;

  final String phoneNumber;
  final String email;
  final String password;

  final int remainingEmailTimerSeconds;
  final int remainingPhoneNumberTimerSeconds;

  const ConfirmAccountUiState({
    required this.purpose,
    required this.isConfirmingEmail,
    required this.isConfirmingPhoneNumber,
    required this.isResendingEmailCode,
    required this.isResendingPhoneNumberCode,
    required this.emailConfirmationRequired,
    required this.phoneNumberConfirmationRequired,
    required this.emailConfirmationCode,
    required this.phoneNumberConfirmationCode,
    required this.isEmailConfirmed,
    required this.isPhoneNumberConfirmed,
    required this.phoneNumber,
    required this.email,
    required this.password,
    required this.remainingEmailTimerSeconds,
    required this.remainingPhoneNumberTimerSeconds,
  });

  ConfirmAccountUiState.defaultObj()
      : this(
          purpose: AuthOneTimePasswordPurposeEnum.values.first,
          isConfirmingEmail: false,
          isConfirmingPhoneNumber: false,
          isResendingEmailCode: false,
          isResendingPhoneNumberCode: false,
          isEmailConfirmed: false,
          isPhoneNumberConfirmed: false,
          emailConfirmationRequired: true,
          phoneNumberConfirmationRequired: false,
          emailConfirmationCode: '',
          phoneNumberConfirmationCode: '',
          phoneNumber: '',
          email: '',
          password: '',
          remainingEmailTimerSeconds: 120,
          remainingPhoneNumberTimerSeconds: 120,
        );

  ConfirmAccountUiState copyWith({
    AuthOneTimePasswordPurposeEnum? purpose,
    bool? isConfirmingEmail,
    bool? isConfirmingPhoneNumber,
    bool? isResendingEmailCode,
    bool? isResendingPhoneNumberCode,
    bool? isEmailConfirmed,
    bool? isPhoneNumberConfirmed,
    bool? emailConfirmationRequired,
    bool? phoneNumberConfirmationRequired,
    String? emailConfirmationCode,
    String? phoneNumberConfirmationCode,
    String? phoneNumber,
    String? email,
    String? password,
    int? remainingEmailTimerSeconds,
    int? remainingPhoneNumberTimerSeconds,
  }) =>
      ConfirmAccountUiState(
        purpose: purpose ?? this.purpose,
        isConfirmingEmail: isConfirmingEmail ?? this.isConfirmingEmail,
        isConfirmingPhoneNumber: isConfirmingPhoneNumber ?? this.isConfirmingPhoneNumber,
        isResendingEmailCode: isResendingEmailCode ?? this.isResendingEmailCode,
        isResendingPhoneNumberCode: isResendingPhoneNumberCode ?? this.isResendingPhoneNumberCode,
        isEmailConfirmed: isEmailConfirmed ?? this.isEmailConfirmed,
        isPhoneNumberConfirmed: isPhoneNumberConfirmed ?? this.isPhoneNumberConfirmed,
        emailConfirmationRequired: emailConfirmationRequired ?? this.emailConfirmationRequired,
        phoneNumberConfirmationRequired: phoneNumberConfirmationRequired ?? this.phoneNumberConfirmationRequired,
        emailConfirmationCode: emailConfirmationCode ?? this.emailConfirmationCode,
        phoneNumberConfirmationCode: phoneNumberConfirmationCode ?? this.phoneNumberConfirmationCode,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        email: email ?? this.email,
        password: email ?? this.password,
        remainingEmailTimerSeconds: remainingEmailTimerSeconds ?? this.remainingEmailTimerSeconds,
        remainingPhoneNumberTimerSeconds: remainingPhoneNumberTimerSeconds ?? this.remainingPhoneNumberTimerSeconds,
      );
}