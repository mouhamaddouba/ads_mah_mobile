// class AddressItem {
//   final String id;
//   final double locationLongitude;
//   final double locationLatitude;
//   final String streetName;
//   final String buildingName;
//   final String floor;
//
//   AddressItem({
//     required this.id,
//     required this.locationLongitude,
//     required this.locationLatitude,
//     required this.streetName,
//     required this.buildingName,
//     required this.floor,
//   });
//
//   factory AddressItem.defaultObj() => AddressItem(
//         id: '',
//         locationLongitude: 0.0,
//         locationLatitude: 0.0,
//         streetName: '',
//         buildingName: '',
//         floor: '',
//       );
//
//   AddressItem copyWith({
//     String? id,
//     double? locationLongitude,
//     double? locationLatitude,
//     String? streetName,
//     String? buildingName,
//     String? floor,
//   }) =>
//       AddressItem(
//         id: id ?? this.id,
//         locationLongitude: locationLongitude ?? this.locationLongitude,
//         locationLatitude: locationLatitude ?? this.locationLatitude,
//         streetName: streetName ?? this.streetName,
//         buildingName: buildingName ?? this.buildingName,
//         floor: floor ?? this.floor,
//       );
//
//   factory AddressItem.fromJson(
//     Map<String, dynamic> json,
//   ) =>
//       AddressItem(
//         id: json['id'],
//         locationLongitude: json['locationLongitude'],
//         locationLatitude: json['locationLatitude'],
//         streetName: json['streetName'],
//         buildingName: json['buildingName'],
//         floor: json['floor'],
//       );
//
//   Map<String, dynamic> toJson() => {
//         'id': id,
//         'locationLongitude': locationLongitude,
//         'locationLatitude': locationLatitude,
//         'streetName': streetName,
//         'buildingName': buildingName,
//         'floor': floor,
//       };
// }
