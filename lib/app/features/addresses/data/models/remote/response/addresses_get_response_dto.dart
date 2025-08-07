import 'package:ads_mah_mobile/app/features/shared/data/models/remote/info/address_info_dto.dart';

class AddressesGetResponseDto {
  final String id;
  final AddressInfoDto addressInfo;

  AddressesGetResponseDto({
    required this.id,
    required this.addressInfo,
  });

  factory AddressesGetResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AddressesGetResponseDto(
        id: json['id'] ?? '',
        addressInfo: AddressInfoDto.fromJson(
          json['addressInfo'],
        ),
      );
}
