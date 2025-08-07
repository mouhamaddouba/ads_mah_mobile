import '../../../../data/models/remote/info/delivery_info_dto.dart';
import '../../info/delivery_info.dart';

extension DeliveryInfoDtoExtensions on DeliveryInfoDto {
  DeliveryInfo get toDomain => DeliveryInfo(
        distance: distance,
        deliveryTime: deliveryTime,
        deliveryCost: deliveryCost,
      );
}

extension DeliveryInfoExtensions on DeliveryInfo {
  DeliveryInfoDto get toDto => DeliveryInfoDto(
        distance: distance,
        deliveryTime: deliveryTime,
        deliveryCost: deliveryCost,
      );
}
