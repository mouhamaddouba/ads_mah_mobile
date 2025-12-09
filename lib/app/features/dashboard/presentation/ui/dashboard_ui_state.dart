import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';

import '../../core/enum/dashboard_options_type_enum.dart';
import '../../core/enum/dashboard_page_enum.dart';

@immutable
class DashboardUiState {
  final bool isLoading;
  final bool isDrawerExpanded;
  final String selectedPageKey;
  final bool isLoadingCategories;
  final bool isLoadingCurrentUser;
  final AuthUserData currentUser;
  final List<Category> categories;
  final DashboardOptionsTypeEnum currentOptions;
  final Category? selectedCategory;

  List<Category> get rootCategories {
    return [
      ...categories
        ..removeWhere(
          (
            Category category,
          ) {
            return category.hierarchyRank != 1;
          },
        )
    ];
  }

  const DashboardUiState({
    required this.isLoading,
    required this.isDrawerExpanded,
    required this.selectedPageKey,
    required this.isLoadingCategories,
    required this.isLoadingCurrentUser,
    required this.currentUser,
    required this.categories,
    required this.currentOptions,
    required this.selectedCategory,
  });

  DashboardUiState.defaultObj()
      : this(
          isLoading: false,
          isDrawerExpanded: true,
          selectedPageKey: DashboardPageEnum.home.key,
          isLoadingCategories: true,
          isLoadingCurrentUser: true,
          currentUser: AuthUserData.defaultObj(),
          categories: const [],
          currentOptions: DashboardOptionsTypeEnum.values.first,
          selectedCategory: null,
        );

  DashboardUiState copyWith({
    AdvancedDrawerController? drawerController,
    bool? isLoading,
    bool? isDrawerExpanded,
    String? selectedPageKey,
    bool? isLoadingCategories,
    bool? isLoadingCurrentUser,
    AuthUserData? currentUser,
    List<Category>? categories,
    DashboardOptionsTypeEnum? currentOptions,
    Category? selectedCategory,
  }) =>
      DashboardUiState(
        isLoading: isLoading ?? this.isLoading,
        isDrawerExpanded: isDrawerExpanded ?? this.isDrawerExpanded,
        selectedPageKey: selectedPageKey ?? this.selectedPageKey,
        isLoadingCategories: isLoadingCategories ?? this.isLoadingCategories,
        isLoadingCurrentUser: isLoadingCurrentUser ?? this.isLoadingCurrentUser,
        currentUser: currentUser ?? this.currentUser,
        categories: categories ?? this.categories,
        currentOptions: currentOptions ?? this.currentOptions,
        selectedCategory: selectedCategory ?? this.selectedCategory,
      );
}