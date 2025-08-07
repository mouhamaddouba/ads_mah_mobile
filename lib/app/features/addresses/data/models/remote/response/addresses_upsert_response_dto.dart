import 'package:ads_mah_mobile/app/features/shared/data/models/remote/info/address_info_dto.dart';

class AddressesUpsertResponseDto {
  final String id;
  final AddressInfoDto addressInfo;

  AddressesUpsertResponseDto({
    required this.id,
    required this.addressInfo,
  });

  factory AddressesUpsertResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AddressesUpsertResponseDto(
        id: json['id'] ?? '',
        addressInfo: AddressInfoDto.fromJson(
          json['addressInfo'],
        ),
      );
}
