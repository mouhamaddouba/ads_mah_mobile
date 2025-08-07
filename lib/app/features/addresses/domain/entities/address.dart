import 'package:ads_mah_mobile/app/features/addresses/core/constants/addresses_constants.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/address_info.dart';

class Address {
  final String id;
  final AddressInfo addressInfo;

  bool get isCurrentLocation => id == AddressesConstants.currentLocationId;

  Address({
    required this.id,
    required this.addressInfo,
  });

  factory Address.defaultObj() => Address(
        id: '',
        addressInfo: AddressInfo.defaultObj(),
      );

  Address copyWith({
    String? id,
    AddressInfo? addressInfo,
  }) =>
      Address(
        id: id ?? this.id,
        addressInfo: addressInfo ?? this.addressInfo,
      );

  factory Address.fromJson(
    Map<String, dynamic> json,
  ) =>
      Address(
        id: json['id'] ?? '',
        addressInfo: AddressInfo.fromJson(
          json['addressInfo'],
        ),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'addressInfo': addressInfo.toJson(),
      };

  @override
  String toString() {
    return '${addressInfo.title} - ${addressInfo.locationLongitude} - ${addressInfo.locationLatitude}';
  }
}
