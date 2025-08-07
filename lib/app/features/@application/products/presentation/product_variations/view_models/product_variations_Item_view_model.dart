import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/review_info.dart';

class ProductVariationsItemViewModel {
  final String id;
  final String? sku;
  final bool? isFree;
  final double price;
  final double priceOverride;
  final double stockQuantity;
  final String productId;
  final List<String>? imagesUrls;
  final bool isSelected;
  final bool isFavorite;
  final ReviewInfo reviewInfo;

  ProductVariationsItemViewModel({
    required this.id,
    required this.sku,
    required this.isFree,
    required this.price,
    required this.priceOverride,
    required this.stockQuantity,
    required this.productId,
    required this.imagesUrls,
    required this.isSelected,
    required this.isFavorite,
    required this.reviewInfo,
  });

  ProductVariationsItemViewModel.defaultObj()
      : this(
          id: '',
          sku: null,
          isFree: false,
          price: 0.0,
          priceOverride: 0.0,
          stockQuantity: 0.0,
          productId: '',
          imagesUrls: null,
          isSelected: false,
          isFavorite: false,
          reviewInfo: ReviewInfo.defaultObj(),
        );

  ProductVariationsItemViewModel copyWith({
    String? id,
    String? sku,
    bool? isFree,
    double? price,
    double? priceOverride,
    double? stockQuantity,
    String? productId,
    List<String>? imagesUrls,
    bool? isSelected,
    bool? isFavorite,
    ReviewInfo? reviewInfo,
  }) {
    return ProductVariationsItemViewModel(
      id: id ?? this.id,
      sku: sku ?? this.sku,
      isFree: isFree ?? this.isFree,
      price: price ?? this.price,
      priceOverride: priceOverride ?? this.priceOverride,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      productId: productId ?? this.productId,
      imagesUrls: imagesUrls ?? this.imagesUrls,
      isSelected: isSelected ?? this.isSelected,
      isFavorite: isFavorite ?? this.isFavorite,
      reviewInfo: reviewInfo ?? this.reviewInfo,
    );
  }
}
