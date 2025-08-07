import './auth_tokens_data.dart';
import './auth_user_data.dart';

class AuthData {
  final AuthUserData user;
  final AuthTokensData tokens;

  AuthData({
    required this.user,
    required this.tokens,
  });

  factory AuthData.fromJson(Map<String, dynamic> json,) =>
      AuthData(
        user: AuthUserData.fromJson(
          json['user'],
        ),
        tokens: AuthTokensData.fromJson(
          json['tokens'],
        ),
      );

  Map<String, dynamic> toJson() =>
      <String, dynamic>{
        'user': user.toJson(),
        'tokens': tokens.toJson(),
      };

  AuthData copyWith({
    AuthUserData? user,
    AuthTokensData? tokens,
  }) =>
      AuthData(
        user: user ?? this.user,
        tokens: tokens ?? this.tokens,
      );
}
