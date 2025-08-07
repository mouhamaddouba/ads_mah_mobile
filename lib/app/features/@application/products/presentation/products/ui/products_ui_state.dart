import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/@application/products/presentation/products/view_models/product_get_all_view_model.dart';

class ProductsUiState {
  final bool isLoading;
  final List<ProductGetAllViewModel> viewModels;
  final bool isPaging;
  final Paging paging;
  final String search;
  final String categoryTypeId;
  final List<Category> categories;
  final Category category;
  final double longitude;
  final double latitude;
  final bool? withAppBar;
  final bool? isFavorite;
  final bool isShowMap;

  ProductsUiState({
    required this.isLoading,
    required this.viewModels,
    required this.isPaging,
    required this.paging,
    required this.search,
    required this.categoryTypeId,
    required this.categories,
    required this.category,
    required this.longitude,
    required this.latitude,
    required this.withAppBar,
    required this.isFavorite,
    required this.isShowMap,
  });

  ProductsUiState.defaultObj()
      : this(
          isLoading: true,
          viewModels: ProductGetAllViewModel.defaultObj().mockData,
          isPaging: false,
          paging: Paging.defaultObj().copyWith(
            pageSize: 10,
          ),
          search: '',
          categoryTypeId: '',
          categories: [],
          category: Category.defaultObj(),
          longitude: 0.0,
          latitude: 0.0,
          withAppBar: true,
          isFavorite: null,
          isShowMap: false,
        );

  ProductsUiState copyWith({
    bool? isLoading,
    List<ProductGetAllViewModel>? viewModels,
    bool? isPaging,
    bool? showDelivery,
    Paging? paging,
    String? search,
    String? categoryTypeId,
    List<Category>? categories,
    Category? category,
    double? longitude,
    double? latitude,
    bool? withAppBar,
    bool? isFavorite,
    bool? isShowMap,
  }) =>
      ProductsUiState(
        isLoading: isLoading ?? this.isLoading,
        viewModels: viewModels ?? this.viewModels,
        isPaging: isPaging ?? this.isPaging,
        paging: paging ?? this.paging,
        search: search ?? this.search,
        categoryTypeId: categoryTypeId ?? this.categoryTypeId,
        categories: categories ?? this.categories,
        category: category ?? this.category,
        longitude: longitude ?? this.longitude,
        latitude: latitude ?? this.latitude,
        withAppBar: withAppBar ?? this.withAppBar,
        isFavorite: isFavorite ?? this.isFavorite,
        isShowMap: isShowMap ?? this.isShowMap,
      );
}
