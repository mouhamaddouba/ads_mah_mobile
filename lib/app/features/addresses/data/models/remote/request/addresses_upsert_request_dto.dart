import 'package:ads_mah_mobile/app/features/shared/data/models/remote/info/address_info_dto.dart';

class AddressesUpsertRequestDto {
  final String id;
  final AddressInfoDto addressInfo;

  AddressesUpsertRequestDto({
    required this.id,
    required this.addressInfo,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'addressInfo': addressInfo,
      };
}
