class PhoneNumberInfoDto {
  final String countryCode;
  final String phoneNumber;

  PhoneNumberInfoDto({
    required this.countryCode,
    required this.phoneNumber,
  });

  factory PhoneNumberInfoDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      PhoneNumberInfoDto(
        countryCode: json['countryCode'] ?? '',
        phoneNumber: json['phoneNumber'] ?? '',
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'countryCode': countryCode,
        'phoneNumber': phoneNumber,
      };

  factory PhoneNumberInfoDto.defaultObj() => PhoneNumberInfoDto(
        countryCode: '',
        phoneNumber: '',
      );
}
