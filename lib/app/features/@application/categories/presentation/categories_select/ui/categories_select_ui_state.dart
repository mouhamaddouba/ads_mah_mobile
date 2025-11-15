import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';

import '../../../../../categories/domain/entities/category.dart';
import '../view_models/category_select_view_model.dart';

class CategoriesSelectUiState {
  final bool isLoading;
  final List<CategorySelectViewModel> viewModels;
  final List<CategorySelectViewModel> selectViewModels;
  final String? categoryTypeId;
  final String? parentId;
  final List<Category> selectedCategories;
  final String? storeId;
  final bool? isTabMode;
  final bool isMultiple;
  final String search;
  final bool isPaging;
  final Paging paging;

  CategoriesSelectUiState({
    required this.isLoading,
    required this.viewModels,
    required this.selectViewModels,
    required this.categoryTypeId,
    required this.parentId,
    required this.selectedCategories,
    required this.storeId,
    required this.isTabMode,
    required this.isMultiple,
    required this.search,
    required this.isPaging,
    required this.paging,
  });

  CategoriesSelectUiState.defaultObj()
      : this(
          isLoading: true,
          viewModels: CategorySelectViewModel.defaultObj().mockData,
          selectViewModels: [],
          categoryTypeId: null,
          parentId: null,
          selectedCategories: [],
          storeId: null,
          isTabMode: null,
          isMultiple: false,
          search: '',
          isPaging: false,
          paging: Paging.defaultObj(),
        );

  CategoriesSelectUiState copyWith({
    bool? isLoading,
    List<CategorySelectViewModel>? viewModels,
    List<CategorySelectViewModel>? selectViewModels,
    String? categoryTypeId,
    String? parentId,
    List<Category>? selectedCategories,
    String? storeId,
    bool? isTabMode,
    bool? isMultiple,
    String? search,
    bool? isPaging,
    Paging? paging,
  }) =>
      CategoriesSelectUiState(
        isLoading: isLoading ?? this.isLoading,
        viewModels: viewModels ?? this.viewModels,
        selectViewModels: selectViewModels ?? this.selectViewModels,
        categoryTypeId: categoryTypeId ?? this.categoryTypeId,
        parentId: parentId ?? this.parentId,
        selectedCategories: selectedCategories ?? this.selectedCategories,
        storeId: storeId ?? this.storeId,
        isTabMode: isTabMode ?? this.isTabMode,
        isMultiple: isMultiple ?? this.isMultiple,
        search: search ?? this.search,
        isPaging: isPaging ?? this.isPaging,
        paging: paging ?? this.paging,
      );
}