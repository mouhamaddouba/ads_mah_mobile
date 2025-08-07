class AuthInfoDeviceDto {
  final bool isLoggedIn;
  final bool isActive;
  final String lastActivity;
  final String deviceId;
  final String deviceName;
  final String platform;
  final String browser;
  final String ipAddress;
  final String userAgent;

  AuthInfoDeviceDto({
    required this.isLoggedIn,
    required this.isActive,
    required this.lastActivity,
    required this.deviceId,
    required this.deviceName,
    required this.platform,
    required this.browser,
    required this.ipAddress,
    required this.userAgent,
  });

  factory AuthInfoDeviceDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthInfoDeviceDto(
        isLoggedIn: json['isLoggedIn'],
        isActive: json['isActive'],
        lastActivity: json['lastActivity'],
        deviceId: json['deviceId'],
        deviceName: json['deviceName'] ?? '',
        platform: json['platform'] ?? '',
        browser: json['browser'] ?? '',
        ipAddress: json['ipAddress'],
        userAgent: json['userAgent'],
      );
}
