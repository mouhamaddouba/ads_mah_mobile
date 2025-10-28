import 'package:flutter/foundation.dart' show immutable;

import '../../../domain/entities/auth_user_data.dart';

@immutable
class LoginUiState {
  final AuthUserData user;
  final String password;
  final bool isPasswordShown;
  final bool isPasswordValid;
  final bool isLoggingIn;

  const LoginUiState({
    required this.user,
    required this.isLoggingIn,
    required this.password,
    required this.isPasswordShown,
    required this.isPasswordValid,
  });

  LoginUiState.defaultObj()
      : this(
          user: AuthUserData.defaultObject(),
          isLoggingIn: false,
          password: '',
          isPasswordShown: false,
          isPasswordValid: false,
        );

  LoginUiState copyWith({
    AuthUserData? user,
    bool? isLoggingIn,
    String? password,
    bool? isPasswordShown,
    bool? isPasswordValid,
  }) =>
      LoginUiState(
        user: user ?? this.user,
        isLoggingIn: isLoggingIn ?? this.isLoggingIn,
        password: password ?? this.password,
        isPasswordShown: isPasswordShown ?? this.isPasswordShown,
        isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      );
}