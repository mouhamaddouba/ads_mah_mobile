import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';

import '../../../core/values/enums/auth_personal_title_enum.dart';
import '../../../core/values/enums/auth_register_step_enum.dart';

@immutable
class RegisterUiState {
  final AuthRegisterStepEnum step;

  final bool isLoading;
  final bool isPasswordShown;
  final bool isPasswordConfirmShown;
  final bool isSendingPincode;
  final bool isConfirmingEmail;
  final bool isEmailConfirmed;
  final bool isCodeResendTimerActive;
  final int remainingCodeResendTimerSeconds;
  final bool isRegistering;
  final bool isEmailValid;
  final bool isEmailExists;
  final bool isUsernameValid;
  final bool isFirstNameValid;
  final bool isLastNameValid;

  // final bool isDateOfBirthPicked;
  final bool isDateOfBirthValid;
  final bool isBioValid;
  final bool isResidenceLocationValid;
  final bool isPasswordValid;
  final bool isPasswordRepeatedCorrectly;

  // final Timer codeResendTimer;

  final AuthPersonalTitleEnum personalTitle;
  final DateTime? dateOfBirth;
  final String username;
  final String firstName;
  final String lastName;
  final PhoneNumberInfo phoneNumberInfo;
  final String email;
  final String pincode;
  final String password;
  final String passwordConfirm;
  final int passwordStrength;
  final String role;
  final String bio;
  final String residenceLocation;

  const RegisterUiState({
    required this.step,
    required this.isLoading,
    required this.isPasswordShown,
    required this.isPasswordConfirmShown,
    required this.isSendingPincode,
    required this.isConfirmingEmail,
    required this.isEmailConfirmed,
    required this.isCodeResendTimerActive,
    required this.remainingCodeResendTimerSeconds,
    required this.isRegistering,
    required this.isEmailValid,
    required this.isEmailExists,
    required this.isUsernameValid,
    required this.isFirstNameValid,
    required this.isLastNameValid,
    // required this.isDateOfBirthPicked,
    required this.isDateOfBirthValid,
    required this.isBioValid,
    required this.isResidenceLocationValid,
    required this.isPasswordValid,
    required this.isPasswordRepeatedCorrectly,
    // required this.codeResendTimer,
    required this.personalTitle,
    required this.dateOfBirth,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.phoneNumberInfo,
    required this.email,
    required this.pincode,
    required this.password,
    required this.passwordConfirm,
    required this.passwordStrength,
    required this.role,
    required this.bio,
    required this.residenceLocation,
  });

  RegisterUiState.defaultObj()
      : this(
          step: AuthRegisterStepEnum.values.first,
          isLoading: false,
          isPasswordShown: false,
          isPasswordConfirmShown: false,
          isSendingPincode: false,
          isConfirmingEmail: false,
          isEmailConfirmed: false,
          isCodeResendTimerActive: false,
          remainingCodeResendTimerSeconds: 0,
          isRegistering: false,
          isEmailValid: false,
          isEmailExists: false,
          isUsernameValid: false,
          isFirstNameValid: false,
          isLastNameValid: false,
          // isDateOfBirthPicked: false,
          isDateOfBirthValid: false,
          isBioValid: false,
          isResidenceLocationValid: false,
          isPasswordValid: false,
          isPasswordRepeatedCorrectly: false,
          // codeResendTimer: Timer.periodic(
          //   Duration.zero,
          //   (timer) {},
          // ),
          personalTitle: AuthPersonalTitleEnum.values.first,
          dateOfBirth: null,
          username: '',
          firstName: '',
          lastName: '',
          phoneNumberInfo: PhoneNumberInfo.defaultObj(),
          email: '',
          pincode: '',
          password: '',
          passwordConfirm: '',
          passwordStrength: 0,
          role: '',
          bio: '',
          residenceLocation: '',
        );

  RegisterUiState copyWith({
    AuthRegisterStepEnum? step,
    bool? isLoading,
    bool? isPasswordShown,
    bool? isPasswordConfirmShown,
    bool? isSendingPincode,
    bool? isConfirmingEmail,
    bool? isEmailConfirmed,
    bool? isCodeResendTimerActive,
    int? remainingCodeResendTimerSeconds,
    bool? isRegistering,
    bool? isEmailValid,
    bool? isEmailExists,
    bool? isUsernameValid,
    bool? isFirstNameValid,
    bool? isLastNameValid,
    // bool? isDateOfBirthPicked,
    bool? isDateOfBirthValid,
    bool? isBioValid,
    bool? isResidenceLocationValid,
    bool? isPasswordValid,
    bool? isPasswordRepeatedCorrectly,
    // Timer? codeResendTimer,
    AuthPersonalTitleEnum? personalTitle,
    DateTime? dateOfBirth,
    String? username,
    String? firstName,
    String? lastName,
    PhoneNumberInfo? phoneNumberInfo,
    String? email,
    String? pincode,
    String? password,
    String? passwordConfirm,
    int? passwordStrength,
    String? role,
    String? bio,
    String? residenceLocation,
  }) =>
      RegisterUiState(
        step: step ?? this.step,
        isLoading: isLoading ?? this.isLoading,
        isPasswordShown: isPasswordShown ?? this.isPasswordShown,
        isPasswordConfirmShown: isPasswordConfirmShown ?? this.isPasswordConfirmShown,
        isSendingPincode: isSendingPincode ?? this.isSendingPincode,
        isConfirmingEmail: isConfirmingEmail ?? this.isConfirmingEmail,
        isEmailConfirmed: isEmailConfirmed ?? this.isEmailConfirmed,
        isCodeResendTimerActive: isCodeResendTimerActive ?? this.isCodeResendTimerActive,
        remainingCodeResendTimerSeconds: remainingCodeResendTimerSeconds ?? this.remainingCodeResendTimerSeconds,
        isRegistering: isRegistering ?? this.isRegistering,
        isEmailValid: isEmailValid ?? this.isEmailValid,
        isEmailExists: isEmailExists ?? this.isEmailExists,
        isUsernameValid: isUsernameValid ?? this.isUsernameValid,
        isFirstNameValid: isFirstNameValid ?? this.isFirstNameValid,
        isLastNameValid: isLastNameValid ?? this.isLastNameValid,
        // isDateOfBirthPicked: isDateOfBirthPicked ?? this.isDateOfBirthPicked,
        isDateOfBirthValid: isDateOfBirthValid ?? this.isDateOfBirthValid,
        isBioValid: isBioValid ?? this.isBioValid,
        isResidenceLocationValid: isResidenceLocationValid ?? this.isResidenceLocationValid,
        isPasswordValid: isPasswordValid ?? this.isPasswordValid,
        isPasswordRepeatedCorrectly: isPasswordRepeatedCorrectly ?? this.isPasswordRepeatedCorrectly,
        // codeResendTimer: codeResendTimer ?? this.codeResendTimer,
        personalTitle: personalTitle ?? this.personalTitle,
        dateOfBirth: dateOfBirth ?? this.dateOfBirth,
        username: username ?? this.username,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        phoneNumberInfo: phoneNumberInfo ?? this.phoneNumberInfo,
        email: email ?? this.email,
        pincode: pincode ?? this.pincode,
        password: password ?? this.password,
        passwordConfirm: passwordConfirm ?? this.passwordConfirm,
        passwordStrength: passwordStrength ?? this.passwordStrength,
        role: role ?? this.role,
        bio: bio ?? this.bio,
        residenceLocation: residenceLocation ?? this.residenceLocation,
      );
}