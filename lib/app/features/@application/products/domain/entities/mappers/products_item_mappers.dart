import 'package:ads_mah_mobile/app/features/attachments/domain/entities/mappers/attachment_mappers.dart';

import '../../../data/models/remote/products_item_dto.dart';
import '../products_item.dart';

extension ProductsItemDtoExtensions on ProductsItemDto {
  ProductsItem get toDomain => ProductsItem(
        id: id,
        sku: sku,
        name: name,
        stockQuantity: stockQuantity,
        basePrice: basePrice,
        priceOverride: priceOverride,
        attachments: attachments?.toDomainList,
      );
}

extension ProductsItemExtensions on ProductsItem {
  ProductsItemDto get toDto => ProductsItemDto(
        id: id,
        sku: sku,
        name: name,
        stockQuantity: stockQuantity,
        basePrice: basePrice,
        priceOverride: priceOverride,
        attachments: attachments?.toDtoList,
      );
}

extension ProductsItemDtoListExtensions on List<ProductsItemDto> {
  List<ProductsItem> get toDomainList => map(
        (item) => item.toDomain,
      ).toList();
}

extension ProductsItemListExtensions on List<ProductsItem> {
  List<ProductsItemDto> get toDtoList => map(
        (item) => item.toDto,
      ).toList();
}
