import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/publish_ad/publish_ad_step_enum.dart';
import 'package:flutter/material.dart';

import '../../../domain/entities/ad.dart';

@immutable
class PublishAdUiState {
  final PublishAdStepEnum step;
  final Ad ad;
  final List<Category> categories;
  final Map<int, Category> selectedCategoryLevelToCategory;
  final Map<int, dynamic> categorySpecIdToValue;
  final bool isLoadingCategories;

  bool get isDoingOperation => isLoadingCategories;

  Category? get leafCategory {
    if (selectedCategoryLevelToCategory.isEmpty) {
      return null;
    }

    final lastLevel = selectedCategoryLevelToCategory.keys.reduce(
      (a, b) => a > b ? a : b,
    );

    final lastCategory = selectedCategoryLevelToCategory[lastLevel]!;

    // Ignore placeholder "Choose category" categories (id = -1)
    if (lastCategory.id == -1) {
      return null;
    }

    final isLeaf = lastCategory.children == null || lastCategory.children!.isEmpty;
    if (!isLeaf) {
      return null;
    }

    return lastCategory;
  }

  const PublishAdUiState({
    required this.step,
    required this.ad,
    required this.categories,
    required this.selectedCategoryLevelToCategory,
    required this.categorySpecIdToValue,
    required this.isLoadingCategories,
  });

  PublishAdUiState.defaultObj()
      : this(
          step: PublishAdStepEnum.values.first,
          ad: Ad.defaultObj(),
          categories: [],
          selectedCategoryLevelToCategory: {},
          categorySpecIdToValue: {},
          isLoadingCategories: false,
        );

  PublishAdUiState copyWith({
    PublishAdStepEnum? step,
    Ad? ad,
    List<Category>? categories,
    Map<int, Category>? selectedCategoryLevelToCategory,
    Map<int, dynamic>? selectedCategorySpecIdToValue,
    bool? isLoadingCategories,
  }) =>
      PublishAdUiState(
        step: step ?? this.step,
        ad: ad ?? this.ad,
        categories: categories ?? this.categories,
        selectedCategoryLevelToCategory: selectedCategoryLevelToCategory ?? this.selectedCategoryLevelToCategory,
        categorySpecIdToValue: selectedCategorySpecIdToValue ?? this.categorySpecIdToValue,
        isLoadingCategories: isLoadingCategories ?? this.isLoadingCategories,
      );
}