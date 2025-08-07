import 'contact_time.dart';

class PreferredContactInfo {
  final String method;
  final String value;
  final List<ContactTime> suitableTimes;

  PreferredContactInfo({
    required this.method,
    required this.value,
    required this.suitableTimes,
  });

  factory PreferredContactInfo.defaultObj() => PreferredContactInfo(
        method: '',
        value: '',
        suitableTimes: [],
      );

  factory PreferredContactInfo.fromJson(
    Map<String, dynamic> json,
  ) =>
      PreferredContactInfo(
        method: json['method'],
        value: json['value'],
        suitableTimes: (json['suitableTimes'] as List<dynamic>)
            .map(
              (item) => ContactTime.fromJson(
                item,
              ),
            )
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'method': method,
        'value': value,
        'suitableTimes': suitableTimes
            .map(
              (item) => item.toJson(),
            )
            .toList(),
      };

  PreferredContactInfo copyWith({
    String? method,
    String? value,
    List<ContactTime>? suitableTimes,
  }) =>
      PreferredContactInfo(
        method: method ?? this.method,
        value: value ?? this.value,
        suitableTimes: suitableTimes ?? this.suitableTimes,
      );
}
