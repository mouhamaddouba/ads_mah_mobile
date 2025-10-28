import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:flutter/widgets.dart';

import '../../../core/values/enums/auth_forgot_password_step_enum.dart';
import '../../../domain/entities/auth_user_data.dart';

@immutable
class ForgotPasswordUiState {
  final AuthForgotPasswordStepEnum step;
  final AuthUserData user;
  final String pinCode;
  final String password;
  final String passwordConfirm;
  final bool isPasswordShown;
  final bool isPasswordConfirmShown;
  final bool isResettingPassword;

  bool get isPasswordValid => AppValidationUtils.isPasswordValid(
        password: password,
      );

  bool get isPasswordValidConfirm => AppValidationUtils.isPasswordValid(
        password: passwordConfirm,
      );

  bool get isPasswordRepeatedCorrectly => password == passwordConfirm;

  const ForgotPasswordUiState({
    required this.step,
    required this.user,
    required this.pinCode,
    required this.password,
    required this.passwordConfirm,
    required this.isPasswordShown,
    required this.isPasswordConfirmShown,
    required this.isResettingPassword,
  });

  ForgotPasswordUiState.defaultObj()
      : this(
          step: AuthForgotPasswordStepEnum.values.first,
          user: AuthUserData.defaultObject(),
          pinCode: '',
          password: '',
          passwordConfirm: '',
          isPasswordShown: false,
          isPasswordConfirmShown: false,
          isResettingPassword: false,
        );

  ForgotPasswordUiState copyWith({
    AuthForgotPasswordStepEnum? step,
    AuthUserData? user,
    String? pinCode,
    String? password,
    String? passwordConfirm,
    bool? isPasswordShown,
    bool? isPasswordConfirmShown,
    bool? isResettingPassword,
  }) =>
      ForgotPasswordUiState(
        step: step ?? this.step,
        user: user ?? this.user,
        pinCode: pinCode ?? this.pinCode,
        password: password ?? this.password,
        passwordConfirm: passwordConfirm ?? this.passwordConfirm,
        isPasswordShown: isPasswordShown ?? this.isPasswordShown,
        isPasswordConfirmShown: isPasswordConfirmShown ?? this.isPasswordConfirmShown,
        isResettingPassword: isResettingPassword ?? this.isResettingPassword,
      );
}
