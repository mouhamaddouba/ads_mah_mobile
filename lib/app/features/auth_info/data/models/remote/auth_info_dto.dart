import './auth_info_token_dto.dart';
import './auth_info_user_dto.dart';

class AuthInfoDto {
  final AuthInfoUserDto user;
  final AuthInfoTokenDto tokens;

  AuthInfoDto({
    required this.user,
    required this.tokens,
  });

  factory AuthInfoDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthInfoDto(
        user: AuthInfoUserDto.fromJson(
          json['user'],
        ),
        tokens: AuthInfoTokenDto.fromJson(
          json['tokens'],
        ),
      );
}
