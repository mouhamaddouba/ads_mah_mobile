import 'package:ads_mah_mobile/app/features/shared/data/models/remote/info/address_info_dto.dart';

class AddressesGetAllResponseDto {
  final String id;
  final AddressInfoDto addressInfo;

  AddressesGetAllResponseDto({
    required this.id,
    required this.addressInfo,
  });

  factory AddressesGetAllResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AddressesGetAllResponseDto(
        id: json['id'] ?? '',
        addressInfo: AddressInfoDto.fromJson(
          json['addressInfo'],
        ),
      );
}
