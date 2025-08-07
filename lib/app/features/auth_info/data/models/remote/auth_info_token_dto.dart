class AuthInfoTokenDto {
  final String token;
  final String refreshToken;

  AuthInfoTokenDto({
    required this.token,
    required this.refreshToken,
  });

  factory AuthInfoTokenDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthInfoTokenDto(
        token: json['token'],
        refreshToken: json['refreshToken'],
      );
}
