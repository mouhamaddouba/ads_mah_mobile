import 'package:ads_mah_mobile/app/features/attachments/domain/entities/attachment.dart';

class ProductsItem {
  final String id;
  final String sku;
  final String name;
  final double stockQuantity;
  final double basePrice;
  final double priceOverride;
  final List<Attachment>? attachments;

  ProductsItem({
    required this.id,
    required this.sku,
    required this.name,
    required this.stockQuantity,
    required this.basePrice,
    required this.priceOverride,
    required this.attachments,
  });

  factory ProductsItem.defaultObj() => ProductsItem(
        id: '',
        sku: '',
        name: '',
        stockQuantity: 0.0,
        basePrice: 0.0,
        priceOverride: 0.0,
        attachments: [],
      );

  ProductsItem copyWith({
    String? id,
    String? sku,
    String? name,
    double? quantity,
    double? basePrice,
    double? priceOverride,
    List<Attachment>? attachments,
  }) {
    return ProductsItem(
      id: id ?? this.id,
      sku: sku ?? this.sku,
      name: name ?? this.name,
      stockQuantity: quantity ?? this.stockQuantity,
      basePrice: basePrice ?? this.basePrice,
      priceOverride: priceOverride ?? this.priceOverride,
      attachments: attachments ?? this.attachments,
    );
  }
}
