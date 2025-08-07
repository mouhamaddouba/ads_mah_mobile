import 'package:ads_mah_mobile/app/features/shared/domain/entities/mappers/info/phone_review_info_mappers.dart';

import '../../../data/models/remote/product_variations_item_dto.dart';
import '../mappers/product_variation_attachments_item_mappers.dart';
import '../mappers/product_variation_fields_item_mappers.dart';
import '../product_variations_item.dart';

extension ProductVariationsItemDtoExtensions on ProductVariationsItemDto {
  ProductVariationsItem get toDomain => ProductVariationsItem(
        id: id,
        sku: sku,
        isFree: isFree,
        price: price,
        priceOverride: priceOverride,
        stockQuantity: stockQuantity,
        productId: productId,
        productVariationFields: productVariationFields?.toDomainList,
        productVariationAttachments: productVariationAttachments?.toDomainList,
        isFavorite: isFavorite,
        reviewInfo: reviewInfo.toDomain,
      );
}

extension ProductVariationsItemExtensions on ProductVariationsItem {
  ProductVariationsItemDto get toDto => ProductVariationsItemDto(
        id: id,
        sku: sku,
        isFree: isFree,
        price: price,
        priceOverride: priceOverride,
        stockQuantity: stockQuantity,
        productId: productId,
        productVariationFields: productVariationFields?.toDtoList,
        productVariationAttachments: productVariationAttachments?.toDtoList,
        isFavorite: isFavorite,
        reviewInfo: reviewInfo.toDto,
      );
}

extension ProductVariationsItemDtoListExtensions on List<ProductVariationsItemDto> {
  List<ProductVariationsItem> get toDomainList => map(
        (item) => item.toDomain,
      ).toList();
}

extension ProductVariationsItemListExtensions on List<ProductVariationsItem> {
  List<ProductVariationsItemDto> get toDtoList => map((item) => item.toDto).toList();
}
