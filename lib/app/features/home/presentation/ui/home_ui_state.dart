import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../@application/category_types/domain/entities/category_type.dart';

@immutable
class HomeUiState {
  final bool isLoading;
  final Paging paging;
  final String search;
  final List<CategoryType> categoryTypes;
  final bool isLoadingCategoryType;
  final List<Category> categories;
  final bool isGuest;

  final bool isLoadingCategoryIdToTitle;
  final Map<int, String> categoryIdToCategoryTitle;

  const HomeUiState({
    required this.isLoading,
    required this.paging,
    required this.search,
    required this.categories,
    required this.categoryTypes,
    required this.isLoadingCategoryType,
    required this.isGuest,
    required this.isLoadingCategoryIdToTitle,
    required this.categoryIdToCategoryTitle,
  });

  HomeUiState.defaultObj()
      : this(
          isLoading: false,
          paging: Paging.defaultObj().copyWith(
            pageNumber: 1,
            pageSize: 10,
            withPaging: false,
          ),
          search: '',
          categories: [],
          categoryTypes: [],
          isLoadingCategoryType: false,
          isGuest: false,
          isLoadingCategoryIdToTitle: true,
          categoryIdToCategoryTitle: {},
        );

  HomeUiState copyWith({
    bool? isLoading,
    Paging? paging,
    String? search,
    List<CategoryType>? categoryTypes,
    bool? isLoadingCategoryType,
    List<Category>? categories,
    bool? isGuest,
    bool? isLoadingCategoryTitles,
    Map<int, String>? categoryIdToCategoryTitle,
  }) =>
      HomeUiState(
        isLoading: isLoading ?? this.isLoading,
        paging: paging ?? this.paging,
        search: search ?? this.search,
        categoryTypes: categoryTypes ?? this.categoryTypes,
        isLoadingCategoryType: isLoadingCategoryType ?? this.isLoadingCategoryType,
        categories: categories ?? this.categories,
        isGuest: isGuest ?? this.isGuest,
        isLoadingCategoryIdToTitle: isLoadingCategoryTitles ?? this.isLoadingCategoryIdToTitle,
        categoryIdToCategoryTitle: categoryIdToCategoryTitle ?? this.categoryIdToCategoryTitle,
      );
}