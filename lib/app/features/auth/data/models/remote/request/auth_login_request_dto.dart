class AuthLoginRequestDto {
  final String email;
  final String phoneNumber;
  final String password;
  final bool byEmail;
  final String deviceId;
  final String usedAppVersion;

  AuthLoginRequestDto({
    required this.email,
    required this.phoneNumber,
    required this.password,
    required this.byEmail,
    required this.deviceId,
    required this.usedAppVersion,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'email': email,
        'phoneNumber': phoneNumber,
        'password': password,
        'byEmail': byEmail,
        'deviceId': deviceId,
        'usedAppVersion': usedAppVersion,
      };
}
