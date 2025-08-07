import 'package:ads_mah_mobile/app/features/@application/categories/data/models/remote/categories_item_dto.dart';
import 'package:ads_mah_mobile/app/features/@application/products/data/models/remote/product_variations_item_dto.dart';
import 'package:ads_mah_mobile/app/features/@application/products/data/models/remote/products_item_dto.dart';

class FavoritesGetAllResponseDto {
  final String type;
  final String notes;
  final CategoriesItemDto? category;
  final ProductsItemDto? product;
  final ProductVariationsItemDto? productVariation;

  FavoritesGetAllResponseDto({
    required this.type,
    required this.notes,
    required this.category,
    required this.product,
    required this.productVariation,
  });

  factory FavoritesGetAllResponseDto.fromJson(Map<String, dynamic> json) => FavoritesGetAllResponseDto(
        type: json['type'] ?? '',
        notes: json['notes'] ?? '',
        category: json['category'] == null
            ? null
            : CategoriesItemDto.fromJson(
                json['category'],
              ),
        product: json['product'] == null
            ? null
            : ProductsItemDto.fromJson(
                json['product'],
              ),
        productVariation: json['productVariation'] == null
            ? null
            : ProductVariationsItemDto.fromJson(
                json['productVariation'],
              ),
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'type': type,
        'notes': notes,
        'category': category?.toJson(),
        'product': product?.toJson(),
        'productVariation': productVariation?.toJson(),
      };
}
