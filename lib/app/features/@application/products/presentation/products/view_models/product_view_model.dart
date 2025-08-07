import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/@application/products/domain/entities/product.dart';
import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';

import '../../../../fields/presentation/view_model/fields_Item_view_model.dart';
import '../../product_variations/view_models/product_variations_Item_view_model.dart';

class ProductViewModel extends MockViewModel<ProductViewModel> {
  final Product data;
  final String type;
  final String name;
  final List<String>? imagesUrls;
  final double basePrice;
  final double priceOverride;
  final double? stockQuantity;
  final List<FieldsItemViewModel>? fieldsItemViewModels;
  final List<ProductVariationsItemViewModel>? productVariationsItemViewModels;

  ProductViewModel({
    required this.data,
    required this.type,
    required this.name,
    required this.imagesUrls,
    required this.basePrice,
    required this.priceOverride,
    required this.stockQuantity,
    required this.fieldsItemViewModels,
    required this.productVariationsItemViewModels,
  });

  @override
  ProductViewModel createDefaultObj() => ProductViewModel.defaultObj();

  static ProductViewModel defaultObj() => ProductViewModel(
        data: Product.defaultObj(),
        type: AppConstants.defaultShortString,
        name: AppConstants.defaultShortString,
        imagesUrls: [],
        basePrice: 0.0,
        priceOverride: 0.0,
        stockQuantity: 0.0,
        fieldsItemViewModels: [],
        productVariationsItemViewModels: [],
      );

  ProductViewModel copyWith({
    Product? data,
    String? type,
    String? name,
    List<String>? imagesUrls,
    double? basePrice,
    double? priceOverride,
    double? stockQuantity,
    List<FieldsItemViewModel>? fieldsItemViewModels,
    List<ProductVariationsItemViewModel>? productVariationsItemViewModels,
  }) {
    return ProductViewModel(
      data: data ?? this.data,
      type: type ?? this.type,
      name: name ?? this.name,
      imagesUrls: imagesUrls ?? this.imagesUrls,
      basePrice: basePrice ?? this.basePrice,
      priceOverride: priceOverride ?? this.priceOverride,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      fieldsItemViewModels: fieldsItemViewModels ?? this.fieldsItemViewModels,
      productVariationsItemViewModels: productVariationsItemViewModels ?? this.productVariationsItemViewModels,
    );
  }

  bool get isDefaultObject => data.isDefaultObject;
}
