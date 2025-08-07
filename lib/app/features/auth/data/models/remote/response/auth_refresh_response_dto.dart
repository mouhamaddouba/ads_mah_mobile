class AuthRefreshResponseDto {
  final String accessToken;

  AuthRefreshResponseDto({
    required this.accessToken,
  });

  factory AuthRefreshResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthRefreshResponseDto(
        accessToken: json['accessToken'],
      );
}
