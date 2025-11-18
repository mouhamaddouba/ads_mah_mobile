import 'package:ads_mah_mobile/app/features/ads/core/values/enums/publish_ad/publish_ad_step_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec_value.dart';
import 'package:flutter/material.dart';

import '../../../domain/entities/ad.dart';

@immutable
class PublishAdUiState {
  final PublishAdStepEnum step;
  final AuthUserData user;
  final Ad ad;
  final bool isGiveAway;
  final List<Category> categories;
  final Map<int, List<int>> categoryIdToSiblingsIds;
  final Map<int, Category> categoryIdToCategory;
  final Map<int, Category> selectedCategoryLevelToCategory;

  final Map<int, CategorySpec> categorySpecIdToCategorySpec;
  final Map<int, List<int>> dependencyParentCategorySpecIdToChildrenIds;
  final Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue;
  final Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValues;
  final Map<int, String> quantitativeCategorySpecIdToValue;

  final bool isLoadingUser;
  final bool isLoadingCategories;
  final bool isCreatingAd;

  bool get isDoingOperation => isLoadingCategories || isCreatingAd;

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
    required this.user,
    required this.ad,
    required this.isGiveAway,
    required this.categories,
    required this.categoryIdToSiblingsIds,
    required this.categoryIdToCategory,
    required this.categorySpecIdToCategorySpec,
    required this.selectedCategoryLevelToCategory,
    required this.selectableCategorySpecIdToValue,
    required this.multipleCategorySpecIdToValues,
    required this.quantitativeCategorySpecIdToValue,
    required this.dependencyParentCategorySpecIdToChildrenIds,
    required this.isLoadingUser,
    required this.isLoadingCategories,
    required this.isCreatingAd,
  });

  PublishAdUiState.defaultObj()
      : this(
          step: PublishAdStepEnum.values.first,
          user: AuthUserData.defaultObj(),
          ad: Ad.defaultObj(),
          isGiveAway: false,
          categories: [],
          categoryIdToSiblingsIds: {},
          categoryIdToCategory: {},
          categorySpecIdToCategorySpec: {},
          selectedCategoryLevelToCategory: {},
          selectableCategorySpecIdToValue: {},
          multipleCategorySpecIdToValues: {},
          quantitativeCategorySpecIdToValue: {},
          dependencyParentCategorySpecIdToChildrenIds: {},
          isLoadingUser: true,
          isLoadingCategories: true,
          isCreatingAd: false,
        );

  PublishAdUiState copyWith({
    PublishAdStepEnum? step,
    AuthUserData? user,
    Ad? ad,
    bool? isGiveAway,
    List<Category>? categories,
    Map<int, List<int>>? categoryIdToSiblingsIds,
    Map<int, Category>? categoryIdToCategory,
    Map<int, CategorySpec>? categorySpecIdToCategorySpec,
    Map<int, Category>? selectedCategoryLevelToCategory,
    Map<int, SelectableCategorySpecValue>? selectableCategorySpecIdToValue,
    Map<int, Set<SelectableCategorySpecValue>>? multipleCategorySpecIdToValues,
    Map<int, String>? quantitativeCategorySpecIdToValue,
    Map<int, List<int>>? dependencyParentCategorySpecIdToChildrenIds,
    bool? isLoadingUser,
    bool? isLoadingCategories,
    bool? isCreatingAd,
  }) =>
      PublishAdUiState(
        step: step ?? this.step,
        user: user ?? this.user,
        ad: ad ?? this.ad,
        isGiveAway: isGiveAway ?? this.isGiveAway,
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
        isLoadingUser: isLoadingUser ?? this.isLoadingUser,
        isLoadingCategories: isLoadingCategories ?? this.isLoadingCategories,
        isCreatingAd: isCreatingAd ?? this.isCreatingAd,
      );

  bool isQuantitativeValueValid({
    required QuantitativeCategorySpec spec,
  }) {
    final minConstraint = spec.minValueConstraint;
    final maxConstraint = spec.maxValueConstraint;
    if (minConstraint == null && maxConstraint == null) {
      return true;
    }

    final value = quantitativeCategorySpecIdToValue[spec.id] ?? '';

    if (!spec.isRequired!) {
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
}