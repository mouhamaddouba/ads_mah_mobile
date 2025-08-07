class AuthInfoChangePhoneNumberRequestDto {
  final String countryCode;
  final String newPhoneNumber;

  AuthInfoChangePhoneNumberRequestDto({
    required this.countryCode,
    required this.newPhoneNumber,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'countryCode': countryCode,
        'newPhoneNumber': newPhoneNumber,
      };
}
