import 'package:ads_mah_mobile/app/core/values/constants/enums/app_country_code_enum.dart';

class PhoneNumberInfo {
  final String countryCode;
  final String phoneNumber;

  PhoneNumberInfo({
    required this.countryCode,
    required this.phoneNumber,
  });

  String get text => '$countryCode$phoneNumber';

  PhoneNumberInfo.defaultObj()
      : this(
          countryCode: AppCountryCodeEnum.syria.code,
          phoneNumber: '',
        );

  factory PhoneNumberInfo.fromJson(
    Map<String, dynamic> json,
  ) =>
      PhoneNumberInfo(
        countryCode: json['countryCode'],
        phoneNumber: json['phoneNumber'],
      );

  Map<String, dynamic> toJson() => {
        'countryCode': countryCode,
        'phoneNumber': phoneNumber,
      };

  PhoneNumberInfo copyWith({
    String? countryCode,
    String? phoneNumber,
  }) =>
      PhoneNumberInfo(
        countryCode: countryCode ?? this.countryCode,
        phoneNumber: phoneNumber ?? this.phoneNumber,
      );

  @override
  String toString() {
    return '$countryCode ==> $phoneNumber';
  }
}
