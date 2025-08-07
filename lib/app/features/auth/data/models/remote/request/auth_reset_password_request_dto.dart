class AuthResetPasswordRequestDto {
  final String email;
  final String phoneNumber;
  final bool byEmail;
  final String code;
  final String newPassword;
  final String deviceId;
  final String usedAppVersion;

  AuthResetPasswordRequestDto({
    required this.email,
    required this.phoneNumber,
    required this.byEmail,
    required this.code,
    required this.newPassword,
    required this.deviceId,
    required this.usedAppVersion,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'email': email,
        'phoneNumber': phoneNumber,
        'byEmail': byEmail,
        'code': code,
        'newPassword': newPassword,
        'deviceId': deviceId,
        'usedAppVersion': usedAppVersion,
      };
}
