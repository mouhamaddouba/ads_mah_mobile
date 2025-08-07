import 'package:flutter/widgets.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';

@immutable
class RegisterUiState {
  final bool isLoading;
  final bool isPasswordShown;

  final String nickName;
  final PhoneNumberInfo phoneNumberInfo;
  final String email;
  final String password;
  final String role;

  const RegisterUiState({
    required this.isLoading,
    required this.isPasswordShown,
    required this.nickName,
    required this.phoneNumberInfo,
    required this.email,
    required this.password,
    required this.role,
  });

  RegisterUiState.defaultObj()
      : this(
          isLoading: false,
          isPasswordShown: false,
          nickName: '',
          phoneNumberInfo: PhoneNumberInfo.defaultObj(),
          email: '',
          password: '',
          role: '',
        );

  RegisterUiState copyWith({
    bool? isLoading,
    bool? isPasswordShown,
    String? nickName,
    PhoneNumberInfo? phoneNumberInfo,
    String? email,
    String? password,
    String? role,
  }) =>
      RegisterUiState(
        isLoading: isLoading ?? this.isLoading,
        isPasswordShown: isPasswordShown ?? this.isPasswordShown,
        nickName: nickName ?? this.nickName,
        phoneNumberInfo: phoneNumberInfo ?? this.phoneNumberInfo,
        email: email ?? this.email,
        password: password ?? this.password,
        role: role ?? this.role,
      );
}
