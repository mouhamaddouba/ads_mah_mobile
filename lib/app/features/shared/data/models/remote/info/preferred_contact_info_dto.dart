import 'contact_time_dto.dart';

class PreferredContactInfoDto {
  final String method;
  final String value;
  final List<ContactTimeDto> suitableTimes;

  PreferredContactInfoDto({
    required this.method,
    required this.value,
    required this.suitableTimes,
  });

  factory PreferredContactInfoDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      PreferredContactInfoDto(
        method: json['method'] ?? '',
        value: json['value'] ?? '',
        suitableTimes: (json['suitableTimes'] as List<dynamic>?)
                ?.map(
                  (item) => ContactTimeDto.fromJson(
                    item as Map<String, dynamic>,
                  ),
                )
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
        'method': method,
        'value': value,
        'suitableTimes': suitableTimes
            .map(
              (element) => element.toJson(),
            )
            .toList(),
      };
}
