import '../view_models/product_variations_Item_view_model.dart';

class ProductVariationsUiState {
  final bool isLoading;
  final String productId;
  final String? storeId;
  final List<ProductVariationsItemViewModel> viewModels;
  final ProductVariationsItemViewModel selectedProductVariation;

  ProductVariationsUiState({
    required this.isLoading,
    required this.productId,
    required this.storeId,
    required this.viewModels,
    required this.selectedProductVariation,
  });

  ProductVariationsUiState.defaultObj()
      : this(
          isLoading: true,
          productId: '',
          storeId: '',
          viewModels: [],
          selectedProductVariation: ProductVariationsItemViewModel.defaultObj(),
        );

  ProductVariationsUiState copyWith({
    bool? isLoading,
    String? productId,
    String? storeId,
    List<ProductVariationsItemViewModel>? viewModels,
    ProductVariationsItemViewModel? selectedProductVariation,
  }) =>
      ProductVariationsUiState(
        isLoading: isLoading ?? this.isLoading,
        productId: productId ?? this.productId,
        storeId: storeId ?? this.storeId,
        viewModels: viewModels ?? this.viewModels,
        selectedProductVariation: selectedProductVariation ?? this.selectedProductVariation,
      );
}
