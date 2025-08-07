import 'package:ads_mah_mobile/app/features/addresses/core/constants/addresses_constants.dart';

class AddressInfo {
  final String? title;
  final double? locationLongitude;
  final double? locationLatitude;
  final String? streetName;
  final String? buildingName;
  final String? floor;

  bool get isCurrentLocation => title == AddressesConstants.currentLocation;

  AddressInfo({
    required this.title,
    required this.locationLongitude,
    required this.locationLatitude,
    required this.streetName,
    required this.buildingName,
    required this.floor,
  });

  factory AddressInfo.defaultObj() => AddressInfo(
        title: '',
        locationLongitude: 0.0,
        locationLatitude: 0.0,
        streetName: '',
        buildingName: '',
        floor: '',
      );

  factory AddressInfo.fromJson(
    Map<String, dynamic> json,
  ) =>
      AddressInfo(
        title: json['title'] ?? '',
        locationLongitude: json['locationLongitude'],
        locationLatitude: json['locationLatitude'],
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

  AddressInfo copyWith({
    String? title,
    double? locationLongitude,
    double? locationLatitude,
    String? streetName,
    String? buildingName,
    String? floor,
  }) =>
      AddressInfo(
        title: title ?? this.title,
        locationLongitude: locationLongitude ?? this.locationLongitude,
        locationLatitude: locationLatitude ?? this.locationLatitude,
        streetName: streetName ?? this.streetName,
        buildingName: buildingName ?? this.buildingName,
        floor: floor ?? this.floor,
      );

  @override
  String toString() {
    return '$streetName';
  }
}
