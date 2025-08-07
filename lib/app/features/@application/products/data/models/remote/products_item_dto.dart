import 'package:ads_mah_mobile/app/features/attachments/data/models/remote/attachment_dto.dart';

class ProductsItemDto {
  final String id;
  final String sku;
  final String name;
  final double stockQuantity;
  final double basePrice;
  final double priceOverride;
  final List<AttachmentDto>? attachments;

  const ProductsItemDto({
    required this.id,
    required this.sku,
    required this.name,
    required this.stockQuantity,
    required this.basePrice,
    required this.priceOverride,
    required this.attachments,
  });

  factory ProductsItemDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProductsItemDto(
      id: json['id'],
      sku: json['sku'] ?? '',
      name: json['name'] ?? '',
      stockQuantity: json['stockQuantity'] ?? 0.0,
      basePrice: double.parse(
        json['basePrice'].toString(),
      ),
      priceOverride: double.parse(
        json['priceOverride'].toString(),
      ),
      attachments: json['attachments'] == null
          ? null
          : (json['attachments'] as List<dynamic>)
              .where(
                (element) => element != null,
              )
              .map(
                (element) => AttachmentDto.fromJson(
                  element,
                ),
              )
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sku': sku,
      'name': name,
      'stockQuantity': stockQuantity,
      'basePrice': basePrice,
      'priceOverride': priceOverride,
      'attachments': attachments
          ?.map(
            (attachment) => attachment.toJson(),
          )
          .toList(),
    };
  }
}
