class AuthLoginAsGuestRequestDto {
  final String? deviceId;

  AuthLoginAsGuestRequestDto({
    this.deviceId,
  });

  factory AuthLoginAsGuestRequestDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return AuthLoginAsGuestRequestDto(
      deviceId: json['deviceId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'deviceId': deviceId,
    };
  }
}
