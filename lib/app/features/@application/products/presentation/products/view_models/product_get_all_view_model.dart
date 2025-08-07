import 'package:ads_mah_mobile/app/features/@application/products/domain/entities/product.dart';
import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';

class ProductGetAllViewModel extends MockViewModel<ProductGetAllViewModel> {
  final Product data;
  final double basePrice;
  final double priceOverride;
  final List<String>? imagesUrls;

  ProductGetAllViewModel({
    required this.data,
    required this.basePrice,
    required this.priceOverride,
    required this.imagesUrls,
  });

  @override
  ProductGetAllViewModel createDefaultObj() => ProductGetAllViewModel.defaultObj();

  factory ProductGetAllViewModel.defaultObj() => ProductGetAllViewModel(
        data: Product.defaultObj(),
        basePrice: 0.0,
        priceOverride: 0.0,
        imagesUrls: [],
      );
}
