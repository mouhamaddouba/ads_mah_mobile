import 'package:ads_mah_mobile/app/core/values/constants/enums/currency_enum.dart';

class UnitsInfo {
  final String distanceUnit;
  final String timeUnit;
  final String costUnit;

  UnitsInfo({
    required this.distanceUnit,
    required this.timeUnit,
    required this.costUnit,
  });

  factory UnitsInfo.defaultObj() => UnitsInfo(
        distanceUnit: 'KM',
        timeUnit: 'Minutes',
        costUnit: CurrencyEnum.syria.key,
      );

  factory UnitsInfo.fromJson(
    Map<String, dynamic> json,
  ) =>
      UnitsInfo(
        distanceUnit: json['distanceUnit'] ?? '',
        timeUnit: json['timeUnit'] ?? '',
        costUnit: json['costUnit'] ?? '',
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'distanceUnit': distanceUnit,
        'timeUnit': timeUnit,
        'costUnit': costUnit,
      };

  UnitsInfo copyWith({
    String? distanceUnit,
    String? timeUnit,
    String? costUnit,
  }) =>
      UnitsInfo(
        distanceUnit: distanceUnit ?? this.distanceUnit,
        timeUnit: timeUnit ?? this.timeUnit,
        costUnit: costUnit ?? this.costUnit,
      );
}
