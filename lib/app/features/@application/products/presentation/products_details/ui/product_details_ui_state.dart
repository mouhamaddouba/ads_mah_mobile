import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';

import '../../../domain/entities/product.dart';
import '../../product_variations/view_models/product_variations_Item_view_model.dart';
import '../../products/view_models/product_view_model.dart';

class ProductDetailsUiState {
  final bool isGetLoading;
  final Paging paging;
  final String id;
  final Product product;
  final String? productVariationId;
  final String? productBundleId;
  final List<String>? addOnIds;
  final List<String>? imagesUrls;
  final double quantity;
  final double subTotal;
  final String notes;
  final ProductViewModel productViewModel;
  final ProductVariationsItemViewModel? selectedProductVariation;
  final double productBundleQuantity;
  final double productBundleSubTotal;

  ProductDetailsUiState({
    required this.isGetLoading,
    required this.paging,
    required this.id,
    required this.product,
    required this.productVariationId,
    required this.productBundleId,
    required this.addOnIds,
    required this.imagesUrls,
    required this.quantity,
    required this.subTotal,
    required this.notes,
    required this.productViewModel,
    required this.selectedProductVariation,
    required this.productBundleQuantity,
    required this.productBundleSubTotal,
  });

  ProductDetailsUiState.defaultObj()
      : this(
          isGetLoading: true,
          id: '',
          paging: Paging.defaultObj().copyWith(
            pageSize: 10,
          ),
          product: Product.defaultObj(),
          productVariationId: null,
          productBundleId: null,
          addOnIds: null,
          imagesUrls: [],
          quantity: 0.0,
          subTotal: 0.0,
          notes: '',
          productViewModel: ProductViewModel.defaultObj(),
          selectedProductVariation: null,
          productBundleQuantity: 0.0,
          productBundleSubTotal: 0.0,
        );

  ProductDetailsUiState copyWith({
    bool? isGetLoading,
    Paging? paging,
    String? id,
    Product? product,
    String? productVariationId,
    String? productBundleId,
    List<String>? addOnIds,
    List<String>? imagesUrls,
    double? quantity,
    double? subTotal,
    String? notes,
    ProductViewModel? productViewModel,
    ProductVariationsItemViewModel? selectedProductVariation,
    double? productBundleQuantity,
    double? productBundleSubTotal,
  }) =>
      ProductDetailsUiState(
        isGetLoading: isGetLoading ?? this.isGetLoading,
        paging: paging ?? this.paging,
        id: id ?? this.id,
        product: product ?? this.product,
        productVariationId: productVariationId ?? this.productVariationId,
        productBundleId: productBundleId ?? this.productBundleId,
        addOnIds: addOnIds ?? this.addOnIds,
        imagesUrls: imagesUrls ?? this.imagesUrls,
        quantity: quantity ?? this.quantity,
        subTotal: subTotal ?? this.subTotal,
        notes: notes ?? this.notes,
        productViewModel: productViewModel ?? this.productViewModel,
        selectedProductVariation:
            selectedProductVariation ?? this.selectedProductVariation,
        productBundleQuantity:
            productBundleQuantity ?? this.productBundleQuantity,
        productBundleSubTotal:
            productBundleSubTotal ?? this.productBundleSubTotal,
      );
}
