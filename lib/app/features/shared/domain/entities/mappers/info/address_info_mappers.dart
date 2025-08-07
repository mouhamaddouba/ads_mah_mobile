import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/address_info.dart';

import '../../../../data/models/remote/info/address_info_dto.dart';

extension AddressInfoDtoExtensions on AddressInfoDto {
  AddressInfo get toDomain => AddressInfo(
        title: title,
        locationLongitude: locationLongitude,
        locationLatitude: locationLatitude,
        streetName: streetName,
        buildingName: buildingName,
        floor: floor,
      );
}

extension AddressInfoExtensions on AddressInfo {
  AddressInfoDto get toDto => AddressInfoDto(
        title: title,
        locationLongitude: locationLongitude,
        locationLatitude: locationLatitude,
        streetName: streetName,
        buildingName: buildingName,
        floor: floor,
      );
}
