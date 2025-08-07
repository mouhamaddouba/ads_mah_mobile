class AddressInfoDto {
  final String? title;
  final double? locationLongitude;
  final double? locationLatitude;
  final String? streetName;
  final String? buildingName;
  final String? floor;

  AddressInfoDto({
    required this.title,
    required this.locationLongitude,
    required this.locationLatitude,
    required this.streetName,
    required this.buildingName,
    required this.floor,
  });

  factory AddressInfoDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AddressInfoDto(
        title: json['title'] ?? '',
        locationLongitude: double.parse(
          (json['locationLongitude'] ?? 0.0).toString(),
        ),
        locationLatitude: double.parse(
          (json['locationLatitude'] ?? 0.0).toString(),
        ),
        streetName: json['streetName'],
        buildingName: json['buildingName'],
        floor: json['floor'],
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'title': title,
        'locationLongitude': locationLongitude,
        'locationLatitude': locationLatitude,
        'streetName': streetName,
        'buildingName': buildingName,
        'floor': floor,
      };

  factory AddressInfoDto.defaultObj() => AddressInfoDto(
        title: '',
        locationLongitude: 0.0,
        locationLatitude: 0.0,
        streetName: '',
        buildingName: '',
        floor: '',
      );
}
