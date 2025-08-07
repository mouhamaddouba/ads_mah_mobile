import './auth_info_tokens_data.dart';
import './auth_info_user_data.dart';

class AuthInfoData {
  final AuthInfoUserData user;
  final AuthInfoTokensData tokens;

  AuthInfoData({
    required this.user,
    required this.tokens,
  });

  factory AuthInfoData.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthInfoData(
        user: AuthInfoUserData.fromJson(
          json['user'],
        ),
        tokens: AuthInfoTokensData.fromJson(
          json['tokens'],
        ),
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'user': user.toJson(),
        'tokens': tokens.toJson(),
      };

  AuthInfoData copyWith({
    AuthInfoUserData? user,
    AuthInfoTokensData? tokens,
  }) =>
      AuthInfoData(
        user: user ?? this.user,
        tokens: tokens ?? this.tokens,
      );
}
