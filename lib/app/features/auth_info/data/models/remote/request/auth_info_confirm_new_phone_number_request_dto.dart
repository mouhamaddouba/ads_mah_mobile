class AuthInfoConfirmNewPhoneNumberRequestDto {
  final String countryCode;
  final String newPhoneNumber;
  final String code;

  AuthInfoConfirmNewPhoneNumberRequestDto({
    required this.countryCode,
    required this.newPhoneNumber,
    required this.code,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'countryCode': countryCode,
        'newPhoneNumber': newPhoneNumber,
        'code': code,
      };
}
