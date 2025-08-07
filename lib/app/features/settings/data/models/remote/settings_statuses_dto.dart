import 'settings_statuses_value_dto.dart';

class SettingsStatusesDto {
  final List<String> types;
  final List<SettingsStatusesValueDto> values;

  SettingsStatusesDto({
    required this.types,
    required this.values,
  });

  factory SettingsStatusesDto.defaultObj() => SettingsStatusesDto(
        types: [],
        values: [],
      );

  factory SettingsStatusesDto.fromJson(
    Map<String, dynamic> json,
  ) {
    var typesList = json['types']?.cast<String>() ?? [];
    var valuesList = (json['values'] as List)
        .map(
          (element) => SettingsStatusesValueDto.fromJson(
            element,
          ),
        )
        .toList();

    return SettingsStatusesDto(
      types: typesList,
      values: valuesList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'types': types,
      'values': values
          .map(
            (element) => element.toJson(),
          )
          .toList(),
    };
  }
}
