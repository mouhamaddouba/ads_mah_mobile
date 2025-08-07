import 'package:ads_mah_mobile/app/features/shared/data/models/remote/request/pricing_request_dto.dart';
import 'package:uuid/uuid.dart';

import '../../../data/models/local/pricing_entity.dart';
import '../../../data/models/remote/pricing_dto.dart';
import '../pricing.dart';

extension PricingEntityExtensions on PricingEntity {
  Pricing get toDomain => Pricing(
        price: price,
        isFree: isFree,
        availableWithParent: availableWithParent,
        id: id,
        createdAt: createdAt,
        updatedAt: updatedAt,
        deletedAt: deletedAt,
        createdById: createdById,
        updatedById: updatedById,
        deletedById: deletedById,
        isVisible: isVisible,
        displayOrder: displayOrder,
      );
}

extension PricingExtensions on Pricing {
  PricingEntity get toEntity => PricingEntity(
        price: price,
        isFree: isFree,
        availableWithParent: availableWithParent,
        id: id,
        createdAt: createdAt,
        updatedAt: updatedAt,
        deletedAt: deletedAt,
        createdById: createdById,
        updatedById: updatedById,
        deletedById: deletedById,
        isVisible: isVisible,
        displayOrder: displayOrder,
      );

  PricingRequestDto toDto() => PricingRequestDto(
        price: price,
        isFree: isFree,
        availableWithParent: availableWithParent,
      );
}

extension PricingResponseDtoExtensions on PricingDto {
  Pricing get toDomain => Pricing(
        price: price,
        isFree: isFree,
        availableWithParent: availableWithParent,
        id: const Uuid().v4(),
        createdAt: DateTime.now().toUtc(),
        updatedAt: null,
        deletedAt: null,
        createdById: null,
        updatedById: null,
        deletedById: null,
        isVisible: true,
        displayOrder: 0,
      );
}
