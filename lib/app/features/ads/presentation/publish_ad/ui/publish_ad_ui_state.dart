import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/quantitative_category_spec.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/selectable_category_spec_value.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/publish_ad/publish_ad_step_enum.dart';
import 'package:flutter/material.dart';

import '../../../../@application/categories/domain/entities/category_spec.dart';
import '../../../domain/entities/ad.dart';

@immutable
class PublishAdUiState {
  final PublishAdStepEnum step;
  final Ad ad;
  final List<Category> categories;
  final Map<int, List<int>> categoryIdToSiblingsIds;
  final Map<int, Category> categoryIdToCategory;
  final Map<int, Category> selectedCategoryLevelToCategory;

  final Map<int, CategorySpec> categorySpecIdToCategorySpec;
  final Map<int, List<int>> dependencyParentCategorySpecIdToChildrenIds;
  final Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue;
  final Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValues;
  final Map<int, String> quantitativeCategorySpecIdToValue;

  final bool isLoadingCategories;

  bool get isDoingOperation => isLoadingCategories;

  bool isQuantitativeValueValid({
    required QuantitativeCategorySpec spec,
  }) {
    final minConstraint = spec.minValueConstraint;
    final maxConstraint = spec.maxValueConstraint;
    if (minConstraint == null && maxConstraint == null) {
      return true;
    }

    final value = quantitativeCategorySpecIdToValue[spec.id] ?? '';

    if (!spec.isRequired) {
      if (value.isEmpty) {
        return true;
      }
    }

    final quantitativeValue = double.tryParse(
      value,
    );

    if (quantitativeValue == null) {
      return false;
    }

    final isWithinMinConstraint = minConstraint == null ? true : quantitativeValue >= minConstraint;
    final isWithinMaxConstraint = maxConstraint == null ? true : quantitativeValue <= maxConstraint;

    return isWithinMinConstraint && isWithinMaxConstraint;
  }

  Category? get leafCategory {
    if (selectedCategoryLevelToCategory.isEmpty) {
      return null;
    }

    final lastLevel = selectedCategoryLevelToCategory.keys.reduce(
      (a, b) => a > b ? a : b,
    );

    final lastCategory = selectedCategoryLevelToCategory[lastLevel]!;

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
    required this.categoryIdToSiblingsIds,
    required this.categoryIdToCategory,
    required this.categorySpecIdToCategorySpec,
    required this.selectedCategoryLevelToCategory,
    required this.selectableCategorySpecIdToValue,
    required this.multipleCategorySpecIdToValues,
    required this.quantitativeCategorySpecIdToValue,
    required this.dependencyParentCategorySpecIdToChildrenIds,
    required this.isLoadingCategories,
  });

  PublishAdUiState.defaultObj()
      : this(
          step: PublishAdStepEnum.values.first,
          ad: Ad.defaultObj(),
          categories: [],
          categoryIdToSiblingsIds: {},
          categoryIdToCategory: {},
          categorySpecIdToCategorySpec: {},
          selectedCategoryLevelToCategory: {},
          selectableCategorySpecIdToValue: {},
          multipleCategorySpecIdToValues: {},
          quantitativeCategorySpecIdToValue: {},
          dependencyParentCategorySpecIdToChildrenIds: {},
          isLoadingCategories: false,
        );

  PublishAdUiState copyWith({
    PublishAdStepEnum? step,
    Ad? ad,
    List<Category>? categories,
    Map<int, List<int>>? categoryIdToSiblingsIds,
    Map<int, Category>? categoryIdToCategory,
    Map<int, CategorySpec>? categorySpecIdToCategorySpec,
    Map<int, Category>? selectedCategoryLevelToCategory,
    Map<int, SelectableCategorySpecValue>? selectableCategorySpecIdToValue,
    Map<int, Set<SelectableCategorySpecValue>>? multipleCategorySpecIdToValues,
    Map<int, String>? quantitativeCategorySpecIdToValue,
    Map<int, List<int>>? dependencyParentCategorySpecIdToChildrenIds,
    bool? isLoadingCategories,
  }) =>
      PublishAdUiState(
        step: step ?? this.step,
        ad: ad ?? this.ad,
        categories: categories ?? this.categories,
        categoryIdToSiblingsIds: categoryIdToSiblingsIds ?? this.categoryIdToSiblingsIds,
        categoryIdToCategory: categoryIdToCategory ?? this.categoryIdToCategory,
        categorySpecIdToCategorySpec: categorySpecIdToCategorySpec ?? this.categorySpecIdToCategorySpec,
        selectedCategoryLevelToCategory:
            selectedCategoryLevelToCategory ?? this.selectedCategoryLevelToCategory,
        selectableCategorySpecIdToValue:
            selectableCategorySpecIdToValue ?? this.selectableCategorySpecIdToValue,
        multipleCategorySpecIdToValues:
            multipleCategorySpecIdToValues ?? this.multipleCategorySpecIdToValues,
        quantitativeCategorySpecIdToValue:
            quantitativeCategorySpecIdToValue ?? this.quantitativeCategorySpecIdToValue,
        dependencyParentCategorySpecIdToChildrenIds: dependencyParentCategorySpecIdToChildrenIds ??
            this.dependencyParentCategorySpecIdToChildrenIds,
        isLoadingCategories: isLoadingCategories ?? this.isLoadingCategories,
      );
}