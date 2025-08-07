import 'package:flutter/widgets.dart';

@immutable
class ForgotPasswordUiState {
  final bool isLoading;

  final String phoneNumberOrEmail;

  const ForgotPasswordUiState({
    required this.isLoading,
    required this.phoneNumberOrEmail,
  });

  const ForgotPasswordUiState.defaultObj()
      : this(
          isLoading: false,
          phoneNumberOrEmail: '',
        );

  ForgotPasswordUiState copyWith({
    bool? isLoading,
    String? phoneNumberOrEmail,
  }) =>
      ForgotPasswordUiState(
        isLoading: isLoading ?? this.isLoading,
        phoneNumberOrEmail: phoneNumberOrEmail ?? this.phoneNumberOrEmail,
      );
}
