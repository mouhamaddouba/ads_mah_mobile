class AuthLoginTokensResponseDto {
  final String token;
  final String refreshToken;

  AuthLoginTokensResponseDto({
    required this.token,
    required this.refreshToken,
  });

  factory AuthLoginTokensResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthLoginTokensResponseDto(
        token: json['token'],
        refreshToken: json['refreshToken'],
      );
}
