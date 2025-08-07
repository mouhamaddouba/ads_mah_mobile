import 'package:ads_mah_mobile/app/features/attachments/data/models/remote/attachment_dto.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/remote/info/delivery_info_dto.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/remote/info/review_info_dto.dart';

import '../product_variations_item_dto.dart';

class ProductsGetAllResponseDto {
  final String id;
  final String type;
  final String sku;
  final String name;
  final String? brief;
  final List<String>? storeMenuIds;
  final String? status;
  final List<AttachmentDto>? attachments;
  final double basePrice;
  final double priceOverride;
  final double stockQuantity;
  final DeliveryInfoDto? deliveryInfo;
  final List<ProductVariationsItemDto>? productVariations;
  final bool isFavorite;
  final ReviewInfoDto reviewInfo;
  final bool isVisible;

  const ProductsGetAllResponseDto({
    required this.id,
    required this.sku,
    required this.type,
    required this.name,
    required this.brief,
    required this.storeMenuIds,
    required this.status,
    required this.attachments,
    required this.basePrice,
    required this.priceOverride,
    required this.stockQuantity,
    required this.deliveryInfo,
    required this.productVariations,
    required this.isFavorite,
    required this.reviewInfo,
    required this.isVisible,
  });

  factory ProductsGetAllResponseDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProductsGetAllResponseDto(
      id: json['id'] ?? '',
      sku: json['sku'] ?? '',
      type: json['type'] ?? '',
      name: json['name'] ?? '',
      brief: json['brief'],

      storeMenuIds: json['storeMenuIds'] == null
          ? null
          : (json['storeMenuIds'] as List<dynamic>)
              .map(
                (element) => element.toString(),
              )
              .toList(),
      status: json['status'] ?? '',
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
        json['stockQuantity']?.toString() ??
            json['stockQuantity']?.toString() ??
            '0.0',
      ),
      deliveryInfo: json['deliveryInfo'] == null
          ? null
          : DeliveryInfoDto.fromJson(
              json['deliveryInfo'],
            ),
      productVariations: json['productVariations'] == null
          ? []
          : (json['productVariations'] as List<dynamic>)
              .map(
                (element) => ProductVariationsItemDto.fromJson(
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
      'deliveryInfo': deliveryInfo?.toJson(),
      'productVariations': productVariations
          ?.map(
            (element) => element.toJson(),
          )
          .toList(),
      'isFavorite': isFavorite,
      'reviewInfo': reviewInfo.toJson(),
      'isVisible': isVisible,
    };
  }
}
