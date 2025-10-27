import 'dart:async';

import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:flutter/widgets.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';

import '../../../core/values/enums/auth_personal_title_enum.dart';
import '../../../core/values/enums/auth_register_step_enum.dart';
import '../../../domain/entities/auth_user_data.dart';

@immutable
class RegisterUiState {
  final AuthRegisterStepEnum step;
  final AuthUserData user;
  final String pinCode;
  final String password;
  final String passwordConfirm;
  final bool isPasswordShown;
  final bool isPasswordConfirmShown;
  final bool isRegistering;

  bool get isPasswordValid => AppValidationUtils.isPasswordValid(
        password: password,
      );

  bool get isPasswordValidConfirm => AppValidationUtils.isPasswordValid(
        password: passwordConfirm,
      );

  bool get isPasswordRepeatedCorrectly => password == passwordConfirm;

  const RegisterUiState({
    required this.step,
    required this.user,
    required this.pinCode,
    required this.password,
    required this.passwordConfirm,
    required this.isPasswordShown,
    required this.isPasswordConfirmShown,
    required this.isRegistering,
  });

  RegisterUiState.defaultObj()
      : this(
          step: AuthRegisterStepEnum.values.first,
          user: AuthUserData.defaultObject(),
          pinCode: '',
          password: '',
          passwordConfirm: '',
          isPasswordShown: false,
          isPasswordConfirmShown: false,
          isRegistering: false,
        );

  RegisterUiState copyWith({
    AuthRegisterStepEnum? step,
    AuthUserData? user,
    String? pinCode,
    String? password,
    String? passwordConfirm,
    bool? isPasswordShown,
    bool? isPasswordConfirmShown,
    bool? isRegistering,
  }) =>
      RegisterUiState(
        user: user ?? this.user,
        step: step ?? this.step,
        pinCode: pinCode ?? this.pinCode,
        password: password ?? this.password,
        passwordConfirm: passwordConfirm ?? this.passwordConfirm,
        isPasswordShown: isPasswordShown ?? this.isPasswordShown,
        isPasswordConfirmShown: isPasswordConfirmShown ?? this.isPasswordConfirmShown,
        isRegistering: isRegistering ?? this.isRegistering,
      );
}
