import 'package:ads_mah_mobile/app/features/shared/data/models/remote/info/review_info_dto.dart';

import 'product_variation_attachments_item_dto.dart';
import 'product_variation_fields_item_dto.dart';

class ProductVariationsItemDto {
  final String id;
  final String? sku;
  final bool? isFree;
  final double price;
  final double priceOverride;
  final double stockQuantity;
  final String productId;
  final List<ProductVariationFieldsItemDto>? productVariationFields;
  final List<ProductVariationAttachmentsItemDto>? productVariationAttachments;
  final bool isFavorite;
  final ReviewInfoDto reviewInfo;

  const ProductVariationsItemDto({
    required this.id,
    required this.sku,
    required this.isFree,
    required this.price,
    required this.priceOverride,
    required this.stockQuantity,
    required this.productId,
    required this.productVariationFields,
    required this.productVariationAttachments,
    required this.isFavorite,
    required this.reviewInfo,
  });

  factory ProductVariationsItemDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProductVariationsItemDto(
      id: json['id'],
      sku: json['sku'],
      isFree: json['isFree'],
      price: double.parse(
        json['price'].toString(),
      ),
      priceOverride: double.parse(
        json['priceOverride'].toString(),
      ),
      stockQuantity: double.parse(
        json['stockQuantity'].toString(),
      ),
      productId: json['productId'],
      productVariationFields: json['productVariationFields'] == null
          ? null
          : (json['productVariationFields'] as List<dynamic>)
              .map(
                (element) => ProductVariationFieldsItemDto.fromJson(
                  element,
                ),
              )
              .toList(),
      productVariationAttachments: json['productVariationAttachments'] == null
          ? null
          : (json['productVariationAttachments'] as List<dynamic>)
              .map(
                (element) => ProductVariationAttachmentsItemDto.fromJson(
                  element,
                ),
              )
              .toList(),
      isFavorite: json['isFavorite'],
      reviewInfo: json['reviewInfo'] == null
          ? ReviewInfoDto.defaultObj()
          : ReviewInfoDto.fromJson(
              json['reviewInfo'],
            ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sku': sku,
      'isFree': isFree,
      'price': price,
      'priceOverride': priceOverride,
      'stockQuantity': stockQuantity,
      'productId': productId,
      'productVariationFields': productVariationFields
          ?.map(
            (field) => field.toJson(),
          )
          .toList(),
      'productVariationAttachments': productVariationAttachments
          ?.map(
            (attachment) => attachment.toJson(),
          )
          .toList(),
      'isFavorite': isFavorite,
      'reviewInfo': reviewInfo.toJson(),
    };
  }
}
