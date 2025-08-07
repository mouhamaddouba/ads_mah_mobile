
class AuthInfoDeviceData {
  final bool isLoggedIn;
  final bool isActive;
  final String lastActivity;
  final String deviceId;
  final String deviceName;
  final String platform;
  final String browser;
  final String ipAddress;
  final String userAgent;

  AuthInfoDeviceData({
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

  factory AuthInfoDeviceData.defaultObj() => AuthInfoDeviceData(
        isLoggedIn: false,
        isActive: false,
        lastActivity: '',
        deviceId: '',
        deviceName: '',
        platform: '',
        browser: '',
        ipAddress: '',
        userAgent: '',
      );

  factory AuthInfoDeviceData.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthInfoDeviceData(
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

  Map<String, dynamic> toJson() => <String, dynamic>{
        'isLoggedIn': isLoggedIn,
        'isActive': isActive,
        'lastActivity': lastActivity,
        'deviceId': deviceId,
        'deviceName': deviceName,
        'platform': platform,
        'browser': browser,
        'ipAddress': ipAddress,
      };

  AuthInfoDeviceData copyWith({
    bool? isLoggedIn,
    bool? isActive,
    String? lastActivity,
    String? deviceId,
    String? deviceName,
    String? platform,
    String? browser,
    String? ipAddress,
    String? userAgent,
  }) =>
      AuthInfoDeviceData(
        isLoggedIn: isLoggedIn ?? this.isLoggedIn,
        isActive: isActive ?? this.isActive,
        lastActivity: lastActivity ?? this.lastActivity,
        deviceId: deviceId ?? this.deviceId,
        deviceName: deviceName ?? this.deviceName,
        platform: platform ?? this.platform,
        browser: browser ?? this.browser,
        ipAddress: ipAddress ?? this.ipAddress,
        userAgent: userAgent ?? this.userAgent,
      );
}
