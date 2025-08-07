import 'package:ads_mah_mobile/app/core/values/constants/enums/currency_enum.dart';

class UnitsInfoDto {
  final String distanceUnit;
  final String timeUnit;
  final String costUnit;

  UnitsInfoDto({
    required this.distanceUnit,
    required this.timeUnit,
    required this.costUnit,
  });

  factory UnitsInfoDto.defaultObj() => UnitsInfoDto(
        distanceUnit: 'KM',
        timeUnit: 'Minutes',
        costUnit: CurrencyEnum.syria.key,
      );

  factory UnitsInfoDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      UnitsInfoDto(
        distanceUnit: json['distanceUnit'] ?? '',
        timeUnit: json['timeUnit'] ?? '',
        costUnit: json['costUnit'] ?? '',
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'distanceUnit': distanceUnit,
        'timeUnit': timeUnit,
        'costUnit': costUnit,
      };
}
