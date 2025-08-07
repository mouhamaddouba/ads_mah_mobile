import 'package:ads_mah_mobile/app/features/shared/domain/entities/mappers/info/address_info_mappers.dart';

import '../../../data/models/remote/response/addresses_get_all_response_dto.dart';
import '../../../data/models/remote/response/addresses_get_response_dto.dart';
import '../../../data/models/remote/response/addresses_upsert_response_dto.dart';
import '../address.dart';

extension AddressesGetAllResponseDtoExtensions on AddressesGetAllResponseDto {
  Address get toDomain => Address(
        id: id,
        addressInfo: addressInfo.toDomain,
      );
}

extension AddressesGetResponseDtoExtensions on AddressesGetResponseDto {
  Address get toDomain => Address(
        id: id,
        addressInfo: addressInfo.toDomain,
      );
}

extension AddressesUpsertResponseDtoExtensions on AddressesUpsertResponseDto {
  Address get toDomain => Address(
        id: id,
        addressInfo: addressInfo.toDomain,
      );
}

extension ListAddressesGetResponseDtoExtensions on List<AddressesGetResponseDto> {
  List<Address> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}

extension ListAddressesGetAllResponseDtoExtensions on List<AddressesGetAllResponseDto> {
  List<Address> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}
