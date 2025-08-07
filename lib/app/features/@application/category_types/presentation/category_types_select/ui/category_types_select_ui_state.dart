import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';

import '../../../domain/entities/category_type.dart';
import '../view_models/category_type_select_view_model.dart';

class CategoryTypesSelectUiState {
  final bool isLoading;
  final List<CategoryTypeSelectViewModel> viewModels;
  final List<CategoryTypeSelectViewModel> selectViewModels;
  final CategoryType categoryType;
  final String? categoryTypeId;
  final bool? isPrimary;
  final String search;
  final bool isPaging;
  final Paging paging;

  CategoryTypesSelectUiState({
    required this.isLoading,
    required this.viewModels,
    required this.selectViewModels,
    required this.categoryType,
    required this.categoryTypeId,
    required this.isPrimary,
    required this.search,
    required this.isPaging,
    required this.paging,
  });

  CategoryTypesSelectUiState.defaultObj()
      : this(
          isLoading: true,
          viewModels: CategoryTypeSelectViewModel.defaultObj().mockData,
          selectViewModels: [],
          categoryType: CategoryType.defaultObj(),
          categoryTypeId: null,
          isPrimary: null,
          search: '',
          isPaging: false,
          paging: Paging.defaultObj(),
        );

  CategoryTypesSelectUiState copyWith({
    bool? isLoading,
    List<CategoryTypeSelectViewModel>? viewModels,
    List<CategoryTypeSelectViewModel>? selectViewModels,
    CategoryType? categoryType,
    String? categoryTypeId,
    bool? isPrimary,
    String? search,
    bool? isPaging,
    Paging? paging,
  }) =>
      CategoryTypesSelectUiState(
        isLoading: isLoading ?? this.isLoading,
        viewModels: viewModels ?? this.viewModels,
        selectViewModels: selectViewModels ?? this.selectViewModels,
        categoryType: categoryType ?? this.categoryType,
        categoryTypeId: categoryTypeId ?? this.categoryTypeId,
        isPrimary: isPrimary ?? this.isPrimary,
        search: search ?? this.search,
        isPaging: isPaging ?? this.isPaging,
        paging: paging ?? this.paging,
      );
}
