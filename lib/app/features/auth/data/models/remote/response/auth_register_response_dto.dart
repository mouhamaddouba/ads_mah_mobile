class AuthRegisterResponseDto {
  final String? code;
  final String sentTo;
  final int expiresIn;

  AuthRegisterResponseDto({
    required this.code,
    required this.sentTo,
    required this.expiresIn,
  });

  factory AuthRegisterResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthRegisterResponseDto(
        code: json['code'],
        sentTo: json['sentTo'],
        expiresIn: json['expiresIn'],
      );
}
