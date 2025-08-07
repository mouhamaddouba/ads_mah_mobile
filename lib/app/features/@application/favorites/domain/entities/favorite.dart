import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/categories_item.dart';
import 'package:ads_mah_mobile/app/features/@application/products/domain/entities/product_variations_item.dart';
import 'package:ads_mah_mobile/app/features/@application/products/domain/entities/products_item.dart';

  class Favorite {
    final String type;
    final String notes;
    final CategoriesItem? category;
    final ProductsItem? product;
    final ProductVariationsItem? productVariation;

    Favorite({
      required this.type,
      required this.notes,
      required this.category,
      required this.product,
      required this.productVariation,
    });

    factory Favorite.defaultObj() => Favorite(
          type: '',
          notes: '',
          category: null,
          product: null,
          productVariation: null,
        );

    Favorite copyWith({
      String? type,
      String? notes,
      CategoriesItem? category,
      ProductsItem? product,
      ProductVariationsItem? productVariation,
    }) =>
        Favorite(
          type: type ?? this.type,
          notes: notes ?? this.notes,
          category: category ?? this.category,
          product: product ?? this.product,
          productVariation: productVariation ?? this.productVariation,
        );
  }
