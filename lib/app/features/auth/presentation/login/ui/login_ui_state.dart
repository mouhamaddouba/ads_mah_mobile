import 'package:flutter/foundation.dart' show immutable;

@immutable
class LoginUiState {
  final bool isLoading;

  final bool isPasswordShown;
  final bool isPhoneNumberOrEmailValid;
  final bool isPasswordValid;
  final String phoneNumberOrEmail;
  final String password;

  const LoginUiState({
    required this.isLoading,
    required this.isPasswordShown,
    required this.isPhoneNumberOrEmailValid,
    required this.isPasswordValid,
    required this.phoneNumberOrEmail,
    required this.password,
  });

  const LoginUiState.defaultObj()
      : this(
          isLoading: false,
          isPasswordShown: false,
          isPhoneNumberOrEmailValid: false,
          isPasswordValid: false,
          phoneNumberOrEmail: '',
          password: '',
        );

  LoginUiState copyWith({
    bool? isLoading,
    bool? isPasswordShown,
    bool? isPhoneNumberOrEmailValid,
    bool? isPasswordValid,
    String? phoneNumberOrEmail,
    String? password,
  }) =>
      LoginUiState(
        isLoading: isLoading ?? this.isLoading,
        isPasswordShown: isPasswordShown ?? this.isPasswordShown,
        isPhoneNumberOrEmailValid: isPhoneNumberOrEmailValid ?? this.isPhoneNumberOrEmailValid,
        isPasswordValid: isPasswordValid ?? this.isPasswordValid,
        phoneNumberOrEmail: phoneNumberOrEmail ?? this.phoneNumberOrEmail,
        password: password ?? this.password,
      );
}