import 'package:ads_mah_mobile/app/features/shared/domain/entities/mappers/info/phone_number_info_mappers.dart';

import '../../../../../medias/domain/entities/mappers/media_mappers.dart';
import '../../../../data/models/remote/info/products_shipping_info_dto.dart';
import '../../info/products_shipping_info.dart';

extension ProductsShippingInfoDtoExtensions on ProductsShippingInfoDto {
  ProductsShippingInfo get toDomain => ProductsShippingInfo(
        clientFullName: clientFullName,
        clientPhoneNumberInfo: clientPhoneNumberInfo.toDomain,
        clientCity: clientCity,
        company: company,
        branch: branch,
        placeToShip: placeToShip,
        noticeNumber: noticeNumber,
        noticeImage: noticeImage?.toDomain,
      );
}

extension ProductsShippingInfoExtensions on ProductsShippingInfo {
  ProductsShippingInfoDto get toDto => ProductsShippingInfoDto(
        clientFullName: clientFullName,
        clientPhoneNumberInfo: clientPhoneNumberInfo.toDto,
        clientCity: clientCity,
        company: company,
        branch: branch,
        placeToShip: placeToShip,
        noticeNumber: noticeNumber,
        noticeImage: noticeImage?.toDto,
      );
}
