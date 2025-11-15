import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';

import '../../../../../categories/domain/entities/category.dart';
import '../view_models/category_view_model.dart';

class CategoriesUiState {
  final bool isLoading;
  final bool forceRefresh;
  final List<CategoryViewModel> viewModels;
  final List<CategoryViewModel> selectViewModels;
  final Category category;
  final String? categoryTypeId;
  final String? parentId;
  final String? storeId;
  final String search;
  final bool isPaging;
  final Paging paging;

  CategoriesUiState({
    required this.isLoading,
    required this.forceRefresh,
    required this.viewModels,
    required this.selectViewModels,
    required this.category,
    required this.categoryTypeId,
    required this.parentId,
    required this.storeId,
    required this.search,
    required this.isPaging,
    required this.paging,
  });

  CategoriesUiState.defaultObj()
      : this(
          isLoading: true,
          forceRefresh: false,
          viewModels: CategoryViewModel.defaultObj().mockData,
          selectViewModels: [],
          category: Category.defaultObj(),
          categoryTypeId: null,
          parentId: null,
          storeId: null,
          search: '',
          isPaging: false,
          paging: Paging.defaultObj(),
        );

  CategoriesUiState copyWith({
    bool? isLoading,
    bool? forceRefresh,
    List<CategoryViewModel>? viewModels,
    List<CategoryViewModel>? selectViewModels,
    Category? category,
    String? categoryTypeId,
    String? parentId,
    String? storeId,
    String? search,
    bool? isPaging,
    Paging? paging,
  }) =>
      CategoriesUiState(
        isLoading: isLoading ?? this.isLoading,
        forceRefresh: forceRefresh ?? this.forceRefresh,
        viewModels: viewModels ?? this.viewModels,
        selectViewModels: selectViewModels ?? this.selectViewModels,
        category: category ?? this.category,
        categoryTypeId: categoryTypeId ?? this.categoryTypeId,
        parentId: parentId ?? this.parentId,
        storeId: storeId ?? this.storeId,
        search: search ?? this.search,
        isPaging: isPaging ?? this.isPaging,
        paging: paging ?? this.paging,
      );
}