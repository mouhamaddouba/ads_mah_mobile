class AuthRefreshRequestDto {
  final String accessToken;
  final String refreshToken;
  final String deviceId;
  final String usedAppVersion;

  AuthRefreshRequestDto({
    required this.accessToken,
    required this.refreshToken,
    required this.deviceId,
    required this.usedAppVersion,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'accessToken': accessToken,
        'refreshToken': refreshToken,
        'deviceId': deviceId,
        'usedAppVersion': usedAppVersion,
      };
}
