import 'package:ads_mah_mobile/app/features/attachments/domain/entities/mappers/attachment_mappers.dart';

import '../../../data/models/remote/product_variation_attachments_item_dto.dart';
import '../product_variation_attachments_item.dart';

extension ProductVariationAttachmentsItemDtoExtensions on ProductVariationAttachmentsItemDto {
  ProductVariationAttachmentsItem get toDomain => ProductVariationAttachmentsItem(
        id: id,
        attachment: attachment.toDomain,
        productVariationId: productVariationId,
      );
}

extension ProductVariationAttachmentsItemExtensions on ProductVariationAttachmentsItem {
  ProductVariationAttachmentsItemDto get toDto => ProductVariationAttachmentsItemDto(
        id: id,
        attachment: attachment.toDto,
        productVariationId: productVariationId,
      );
}

extension ProductVariationAttachmentsItemDtoListExtensions on List<ProductVariationAttachmentsItemDto> {
  List<ProductVariationAttachmentsItem> get toDomainList => map(
        (item) => item.toDomain,
      ).toList();
}

extension ProductVariationAttachmentsItemListExtensions on List<ProductVariationAttachmentsItem> {
  List<ProductVariationAttachmentsItemDto> get toDtoList => map(
        (item) => item.toDto,
      ).toList();
}
