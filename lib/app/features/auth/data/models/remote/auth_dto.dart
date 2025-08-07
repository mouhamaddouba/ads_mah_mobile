import './auth_token_dto.dart';
import './auth_user_dto.dart';

class AuthDto {
  final AuthUserDto user;
  final AuthTokenDto tokens;

  AuthDto({
    required this.user,
    required this.tokens,
  });

  factory AuthDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthDto(
        user: AuthUserDto.fromJson(
          json['user'],
        ),
        tokens: AuthTokenDto.fromJson(
          json['tokens'],
        ),
      );
}
