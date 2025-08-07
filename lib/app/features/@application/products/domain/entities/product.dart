import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/attachments/domain/entities/attachment.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/delivery_info.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/review_info.dart';

import 'product_fields_item.dart';
import 'product_variations_item.dart';

class Product {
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
  final List<Attachment>? attachments;
  final double basePrice;
  final double priceOverride;
  final double stockQuantity;
  final bool isCustomizable;
  final List<ProductFieldsItem>? productFields;
  final List<ProductVariationsItem>? productVariations;
  final DeliveryInfo? deliveryInfo;
  final bool isFavorite;
  final ReviewInfo reviewInfo;
  final bool isVisible;

  Product({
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

  factory Product.defaultObj() => Product(
        id: '',
        type: AppConstants.defaultShortString,
        sku: AppConstants.defaultShortString,
        name: AppConstants.defaultShortString,
        brief: AppConstants.defaultLongString,
        description: AppConstants.defaultLongString,
        seoMetadata: AppConstants.defaultLongString,
        categoryTypeId: null,
        tags: [],
        categoriesIds: [],
        brandsIds: [],
        storeMenuIds: null,
        status: null,
        attachments: [],
        basePrice: 0.0,
        priceOverride: 0.0,
        stockQuantity: 0,
        isCustomizable: false,
        productFields: [],
        productVariations: [],
        deliveryInfo: null,
        isFavorite: false,
        reviewInfo: ReviewInfo.defaultObj(),
        isVisible: true,
      );

  Product copyWith({
    String? id,
    String? type,
    String? sku,
    String? name,
    String? brief,
    String? description,
    String? seoMetadata,
    String? categoryTypeId,
    List<String>? tags,
    List<String>? categoriesIds,
    List<String>? brandsIds,
    List<String>? storeMenuIds,
    String? status,
    List<Attachment>? attachments,
    double? basePrice,
    double? priceOverride,
    double? stockQuantity,
    bool? isCustomizable,
    List<ProductFieldsItem>? productFields,
    List<ProductVariationsItem>? productVariations,
    DeliveryInfo? deliveryInfo,
    bool? isFavorite,
    ReviewInfo? reviewInfo,
    bool? isVisible,
  }) {
    return Product(
      id: id ?? this.id,
      type: type ?? this.type,
      sku: sku ?? this.sku,
      name: name ?? this.name,
      brief: brief ?? this.brief,
      description: description ?? this.description,
      seoMetadata: seoMetadata ?? this.seoMetadata,
      categoryTypeId: categoryTypeId ?? this.categoryTypeId,
      tags: tags ?? this.tags,
      categoriesIds: categoriesIds ?? this.categoriesIds,
      brandsIds: brandsIds ?? this.brandsIds,
      storeMenuIds: storeMenuIds ?? this.storeMenuIds,
      status: status ?? this.status,
      attachments: attachments ?? this.attachments,
      basePrice: basePrice ?? this.basePrice,
      priceOverride: priceOverride ?? this.priceOverride,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      isCustomizable: isCustomizable ?? this.isCustomizable,
      productFields: productFields ?? this.productFields,
      productVariations: productVariations ?? this.productVariations,
      deliveryInfo: deliveryInfo ?? this.deliveryInfo,
      isFavorite: isFavorite ?? this.isFavorite,
      reviewInfo: reviewInfo ?? this.reviewInfo,
      isVisible: isVisible ?? this.isVisible,
    );
  }

  bool get isDefaultObject => id.isEmpty;
}
