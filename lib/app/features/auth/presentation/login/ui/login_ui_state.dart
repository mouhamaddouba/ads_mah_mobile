import 'package:flutter/foundation.dart' show immutable;

@immutable
class LoginUiState {
  final bool isLoading;

  final bool isPasswordShown;

  final String phoneNumberOrEmail;
  final String password;

  const LoginUiState({
    required this.isLoading,
    required this.isPasswordShown,
    required this.phoneNumberOrEmail,
    required this.password,
  });

  const LoginUiState.defaultObj()
      : this(
          isLoading: false,
          isPasswordShown: false,
          phoneNumberOrEmail: '',
          password: '',
        );

  LoginUiState copyWith({
    bool? isLoading,
    bool? isPasswordShown,
    String? phoneNumberOrEmail,
    String? password,
  }) =>
      LoginUiState(
        isLoading: isLoading ?? this.isLoading,
        isPasswordShown: isPasswordShown ?? this.isPasswordShown,
        phoneNumberOrEmail: phoneNumberOrEmail ?? this.phoneNumberOrEmail,
        password: password ?? this.password,
      );
}
