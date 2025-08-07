import 'package:ads_mah_mobile/app/features/attachments/data/models/remote/attachment_dto.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/remote/info/delivery_info_dto.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/remote/info/review_info_dto.dart';

import '../product_fields_item_dto.dart';
import '../product_variations_item_dto.dart';

class ProductsGetResponseDto {
  final String id;
  final String type;
  final String sku;
  final String name;
  final String? brief;
  final String? description;
  final String? seoMetadata;
  final String? categoryTypeId;
  final List<String>? tags;
  final List<String>? categoriesIds;
  final List<String>? brandsIds;
  final List<String>? storeMenuIds;
  final String? status;
  final List<AttachmentDto>? attachments;
  final double basePrice;
  final double priceOverride;
  final double stockQuantity;
  final bool isCustomizable;
  final List<ProductFieldsItemDto>? productFields;
  final List<ProductVariationsItemDto>? productVariations;
  final DeliveryInfoDto? deliveryInfo;
  final bool isFavorite;
  final ReviewInfoDto reviewInfo;
  final bool isVisible;

  const ProductsGetResponseDto({
    required this.id,
    required this.type,
    required this.sku,
    required this.name,
    required this.brief,
    required this.description,
    required this.seoMetadata,
    required this.categoryTypeId,
    required this.tags,
    required this.categoriesIds,
    required this.brandsIds,
    required this.storeMenuIds,
    required this.status,
    required this.attachments,
    required this.basePrice,
    required this.priceOverride,
    required this.stockQuantity,
    required this.isCustomizable,
    required this.productFields,
    required this.productVariations,
    required this.deliveryInfo,
    required this.isFavorite,
    required this.reviewInfo,
    required this.isVisible,
  });

  factory ProductsGetResponseDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProductsGetResponseDto(
      id: json['id'],
      type: json['type'] ?? '',
      sku: json['sku'] ?? '',
      name: json['name'],
      brief: json['brief'],
      description: json['description'],
      seoMetadata: json['seoMetadata'],
      categoryTypeId: json['categoryTypeId'],
      tags: json['tags'] == null
          ? null
          : (json['tags'] as List<dynamic>)
              .map(
                (element) => element.toString(),
              )
              .toList(),
      categoriesIds: json['categoriesIds'] == null
          ? null
          : (json['categoriesIds'] as List<dynamic>)
              .map(
                (element) => element.toString(),
              )
              .toList(),
      brandsIds: json['brandsIds'] == null
          ? null
          : (json['brandsIds'] as List<dynamic>)
              .map(
                (element) => element.toString(),
              )
              .toList(),
      storeMenuIds: json['storeMenuIds'] == null
          ? null
          : (json['storeMenuIds'] as List<dynamic>)
              .map(
                (element) => element.toString(),
              )
              .toList(),
      status: json['status'],
      attachments: json['attachments'] == null
          ? null
          : (json['attachments'] as List<dynamic>)
              .map(
                (element) => AttachmentDto.fromJson(
                  element,
                ),
              )
              .toList(),
      basePrice: double.parse(
        json['basePrice'].toString(),
      ),
      priceOverride: double.parse(
        json['priceOverride'].toString(),
      ),
      stockQuantity: double.parse(
        json['stockQuantity'].toString(),
      ),
      isCustomizable: json['isCustomizable'],
      productFields: json['productFields'] == null
          ? []
          : (json['productFields'] as List<dynamic>)
              .map(
                (element) => ProductFieldsItemDto.fromJson(
                  element,
                ),
              )
              .toList(),
      productVariations: json['productVariations'] == null
          ? []
          : (json['productVariations'] as List<dynamic>)
              .map(
                (element) => ProductVariationsItemDto.fromJson(
                  element,
                ),
              )
              .toList(),
      deliveryInfo: json['deliveryInfo'] == null
          ? null
          : DeliveryInfoDto.fromJson(
              json['deliveryInfo'],
            ),
      isFavorite: json['isFavorite'],
      reviewInfo: json['reviewInfo'] == null
          ? ReviewInfoDto.defaultObj()
          : ReviewInfoDto.fromJson(
              json['reviewInfo'],
            ),
      isVisible: json['isVisible'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'sku': sku,
      'name': name,
      'brief': brief,
      'description': description,
      'seoMetadata': seoMetadata,
      'categoryTypeId': categoryTypeId,
      'tags': tags,
      'categoriesIds': categoriesIds,
      'brandsIds': brandsIds,
      'storeMenuIds': storeMenuIds,
      'status': status,
      'attachments': attachments
          ?.map(
            (element) => element.toJson(),
          )
          .toList(),
      'basePrice': basePrice,
      'priceOverride': priceOverride,
      'stockQuantity': stockQuantity,
      'isCustomizable': isCustomizable,
      'productFields': productFields
          ?.map(
            (element) => element.toJson(),
          )
          .toList(),
      'productVariations': productVariations
          ?.map(
            (element) => element.toJson(),
          )
          .toList(),
      'deliveryInfo': deliveryInfo?.toJson(),
      'isFavorite': isFavorite,
      'reviewInfo': reviewInfo.toJson(),
      'isVisible': isVisible,
    };
  }
}
