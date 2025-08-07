class AuthRegisterRequestDto {
  final String nickName;
  final String email;
  final String countryCode;
  final String phoneNumber;
  final String password;
  final String role;
  final String deviceId;
  final String usedAppVersion;

  AuthRegisterRequestDto({
    required this.nickName,
    required this.email,
    required this.countryCode,
    required this.phoneNumber,
    required this.password,
    required this.role,
    required this.deviceId,
    required this.usedAppVersion,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'nickName': nickName,
        'email': email,
        'countryCode': countryCode,
        'phoneNumber': phoneNumber,
        'password': password,
        'role': role,
        'deviceId': deviceId,
        'usedAppVersion': usedAppVersion,
      };
}
