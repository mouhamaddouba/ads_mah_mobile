import 'phone_number_info.dart';

class PersonInfo {
  final String name;
  final List<PhoneNumberInfo> phoneNumbers;

  PersonInfo({
    required this.name,
    required this.phoneNumbers,
  });

  factory PersonInfo.defaultObj() => PersonInfo(
        name: '',
        phoneNumbers: [],
      );

  factory PersonInfo.fromJson(
    Map<String, dynamic> json,
  ) =>
      PersonInfo(
        name: json['name'],
        phoneNumbers: (json['phoneNumbers'] as List<dynamic>)
            .map(
              (item) => PhoneNumberInfo.fromJson(
                item,
              ),
            )
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'phoneNumbers': phoneNumbers
            .map(
              (item) => item.toJson(),
            )
            .toList(),
      };

  PersonInfo copyWith({
    String? name,
    List<PhoneNumberInfo>? phoneNumbers,
  }) =>
      PersonInfo(
        name: name ?? this.name,
        phoneNumbers: phoneNumbers ?? this.phoneNumbers,
      );
}
