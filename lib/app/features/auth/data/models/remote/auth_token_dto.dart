class AuthTokenDto {
  final String token;
  final String refreshToken;

  AuthTokenDto({
    required this.token,
    required this.refreshToken,
  });

  factory AuthTokenDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthTokenDto(
        token: json['token'],
        refreshToken: json['refreshToken'],
      );
}
