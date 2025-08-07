import 'phone_number_info_dto.dart';

class PersonInfoDto {
  final String name;
  final List<PhoneNumberInfoDto> phoneNumbers;

  PersonInfoDto({
    required this.name,
    required this.phoneNumbers,
  });

  factory PersonInfoDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      PersonInfoDto(
        name: json['name'],
        phoneNumbers: (json['phoneNumbers'] as List<dynamic>? ?? [])
            .map(
              (item) => PhoneNumberInfoDto.fromJson(
                item,
              ),
            )
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'phoneNumbers': phoneNumbers
            .map(
              (element) => element.toJson(),
            )
            .toList(),
      };
}
