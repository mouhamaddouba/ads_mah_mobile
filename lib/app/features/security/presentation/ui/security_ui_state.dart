import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

@immutable
class SecurityUiState {
  final AuthUserData userBeforeUpdate;
  final AuthUserData user;
  final bool isLoadingUser;
  final bool isPasswordRecent;
  final bool is2FAEnabled;

  const SecurityUiState({
    required this.userBeforeUpdate,
    required this.user,
    required this.isLoadingUser,
    required this.isPasswordRecent,
    required this.is2FAEnabled,
  });

  SecurityUiState.defaultObj()
      : this(
          userBeforeUpdate: AuthUserData.defaultObject(),
          user: AuthUserData.defaultObject(),
          isLoadingUser: true,
          isPasswordRecent: false,
          is2FAEnabled: false,
        );

  SecurityUiState copyWith({
    AuthUserData? userBeforeUpdate,
    AuthUserData? user,
    bool? isLoadingUser,
    bool? isPasswordRecent,
    bool? is2FAEnabled,
  }) =>
      SecurityUiState(
        userBeforeUpdate: userBeforeUpdate ?? this.userBeforeUpdate,
        user: user ?? this.user,
        isLoadingUser: isLoadingUser ?? this.isLoadingUser,
        isPasswordRecent: isPasswordRecent ?? this.isPasswordRecent,
        is2FAEnabled: is2FAEnabled ?? this.is2FAEnabled,
      );
}