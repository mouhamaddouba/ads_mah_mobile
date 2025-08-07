import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/review_info.dart';

import 'product_variation_attachments_item.dart';
import 'product_variation_fields_item.dart';

class ProductVariationsItem {
  final String id;
  final String? sku;
  final bool? isFree;
  final double price;
  final double priceOverride;
  final double stockQuantity;
  final String productId;
  final List<ProductVariationFieldsItem>? productVariationFields;
  final List<ProductVariationAttachmentsItem>? productVariationAttachments;
  final bool isFavorite;
  final ReviewInfo reviewInfo;

  const ProductVariationsItem({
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

  factory ProductVariationsItem.defaultObj() => ProductVariationsItem(
        id: '',
        sku: null,
        isFree: false,
        price: 0.0,
        priceOverride: 0.0,
        stockQuantity: 0.0,
        productId: '',
        productVariationFields: [],
        productVariationAttachments: [],
        isFavorite: false,
        reviewInfo: ReviewInfo.defaultObj(),
      );

  ProductVariationsItem copyWith({
    String? id,
    String? sku,
    bool? isFree,
    double? price,
    double? priceOverride,
    double? stockQuantity,
    String? productId,
    List<ProductVariationFieldsItem>? productVariationFields,
    List<ProductVariationAttachmentsItem>? productVariationAttachments,
    bool? isFavorite,
    ReviewInfo? reviewInfo,
  }) {
    return ProductVariationsItem(
      id: id ?? this.id,
      sku: sku ?? this.sku,
      isFree: isFree ?? this.isFree,
      price: price ?? this.price,
      priceOverride: priceOverride ?? this.priceOverride,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      productId: productId ?? this.productId,
      productVariationFields: productVariationFields ?? this.productVariationFields,
      productVariationAttachments: productVariationAttachments ?? this.productVariationAttachments,
      isFavorite: isFavorite ?? this.isFavorite,
      reviewInfo: reviewInfo ?? this.reviewInfo,
    );
  }
}
