import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:flutter/material.dart';

import '../../categories/view_models/category_view_model.dart';

class CategoriesSheetUiState {
  final bool isLoading;
  final bool forceRefresh;
  final List<CategoryViewModel> viewModels;
  final String? categoryTypeId;
  final String? storeId;
  final Paging paging;
  final String search;
  final ScrollController scrollController;

  CategoriesSheetUiState({
    required this.isLoading,
    required this.forceRefresh,
    required this.viewModels,
    required this.paging,
    required this.categoryTypeId,
    required this.storeId,
    required this.search,
    required this.scrollController,
  });

  CategoriesSheetUiState.defaultObj()
      : this(
          isLoading: true,
          forceRefresh: false,
          viewModels: [],
          paging: Paging.defaultObj().copyWith(
            pageSize: 10,
          ),
          categoryTypeId: null,
          storeId: null,
          search: '',
          scrollController: ScrollController(),
        );

  CategoriesSheetUiState copyWith({
    bool? isLoading,
    bool? forceRefresh,
    List<CategoryViewModel>? viewModels,
    String? categoryTypeId,
    String? storeId,
    bool? showDelivery,
    Paging? paging,
    String? search,
    ScrollController? scrollController,
  }) =>
      CategoriesSheetUiState(
        isLoading: isLoading ?? this.isLoading,
        forceRefresh: forceRefresh ?? this.forceRefresh,
        viewModels: viewModels ?? this.viewModels,
        categoryTypeId: categoryTypeId ?? this.categoryTypeId,
        storeId: storeId ?? this.storeId,
        paging: paging ?? this.paging,
        search: search ?? this.search,
        scrollController: scrollController ?? this.scrollController,
      );
}
