import 'package:ads_mah_mobile/app/features/attachments/domain/entities/mappers/attachment_mappers.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/mappers/info/delivery_info_mappers.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/mappers/info/phone_review_info_mappers.dart';

import '../../../data/models/remote/response/products_get_all_response_dto.dart';
import '../../../data/models/remote/response/products_get_response_dto.dart';
import '../product.dart';
import 'product_fields_item_mappers.dart';
import 'product_variations_item_mappers.dart';

extension ProductsGetAllResponseDtoExtensions on ProductsGetAllResponseDto {
  Product get toDomain => Product(
        id: id,
        type: type,
        sku: sku,
        name: name,
        categoryTypeId: null,
        isVisible: isVisible,
        status: status,
        attachments: attachments?.toDomainList,
        brief: brief,
        description: null,
        seoMetadata: null,
        tags: null,
        categoriesIds: [],
        brandsIds: null,
        storeMenuIds: storeMenuIds,
        basePrice: basePrice,
        priceOverride: priceOverride,
        stockQuantity: stockQuantity,
        isCustomizable: false,
        productFields: null,
        productVariations: productVariations?.toDomainList,
        deliveryInfo: deliveryInfo?.toDomain,
        isFavorite: isFavorite,
        reviewInfo: reviewInfo.toDomain,
      );
}

extension ProductsGetResponseDtoExtensions on ProductsGetResponseDto {
  Product get toDomain => Product(
        id: id,
        type: type,
        sku: sku,
        name: name,
        categoryTypeId: categoryTypeId,
        isVisible: isVisible,
        status: status,
        attachments: attachments?.toDomainList,
        brief: brief,
        description: description,
        seoMetadata: seoMetadata,
        tags: tags,
        categoriesIds: categoriesIds,
        brandsIds: brandsIds,
        storeMenuIds: storeMenuIds,
        basePrice: basePrice,
        priceOverride: priceOverride,
        stockQuantity: stockQuantity,
        isCustomizable: isCustomizable,
        productFields: productFields?.toDomainList,
        productVariations: productVariations?.toDomainList,
        deliveryInfo: deliveryInfo?.toDomain,
        isFavorite: isFavorite,
        reviewInfo: reviewInfo.toDomain,
      );
}

extension ProductsGetAllResponseDtoListExtensions on List<ProductsGetAllResponseDto> {
  List<Product> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}

extension ProductsGetResponseDtoListExtensions on List<ProductsGetResponseDto> {
  List<Product> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}
