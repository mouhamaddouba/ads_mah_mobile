import 'package:ads_mah_mobile/app/features/ads/core/values/enums/publish_ad/publish_ad_step_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:ads_mah_mobile/app/features/categories/core/values/enums/category_spec_type_enum.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec_value.dart';
import 'package:flutter/material.dart';

import '../../../core/values/enums/publish_ad/publish_ad_mode_enum.dart';
import '../../../domain/entities/ad.dart';
import '../../../../generic/location_selector/domain/entities/location_models.dart';

@immutable
class PublishAdUiState {
  final PublishAdStepEnum step;
  final PublishAdModeEnum mode;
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
  final bool isUpsertingAd;
  final bool isLoadingAd;
  final LocationSelection? addressSelection;

  bool get isLoading => isLoadingCategories || isLoadingUser || isLoadingAd;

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
    required this.mode,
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
    required this.isUpsertingAd,
    required this.isLoadingAd,
    required this.addressSelection,
  });

  PublishAdUiState.defaultObj()
      : this(
          step: PublishAdStepEnum.values.first,
          mode: PublishAdModeEnum.values.first,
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
          isUpsertingAd: false,
          isLoadingAd: true,
          addressSelection: null,
        );

  PublishAdUiState copyWith({
    PublishAdStepEnum? step,
    PublishAdModeEnum? mode,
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
    bool? isUpsertingAd,
    bool? isLoadingAd,
    LocationSelection? addressSelection,
  }) =>
      PublishAdUiState(
        step: step ?? this.step,
        mode: mode ?? this.mode,
        user: user ?? this.user,
        ad: ad ?? this.ad,
        isGiveAway: isGiveAway ?? this.isGiveAway,
        categories: categories ?? this.categories,
        categoryIdToSiblingsIds: categoryIdToSiblingsIds ?? this.categoryIdToSiblingsIds,
        categoryIdToCategory: categoryIdToCategory ?? this.categoryIdToCategory,
        categorySpecIdToCategorySpec: categorySpecIdToCategorySpec ?? this.categorySpecIdToCategorySpec,
        selectedCategoryLevelToCategory: selectedCategoryLevelToCategory ?? this.selectedCategoryLevelToCategory,
        selectableCategorySpecIdToValue: selectableCategorySpecIdToValue ?? this.selectableCategorySpecIdToValue,
        multipleCategorySpecIdToValues: multipleCategorySpecIdToValues ?? this.multipleCategorySpecIdToValues,
        quantitativeCategorySpecIdToValue: quantitativeCategorySpecIdToValue ?? this.quantitativeCategorySpecIdToValue,
        dependencyParentCategorySpecIdToChildrenIds: dependencyParentCategorySpecIdToChildrenIds ?? this.dependencyParentCategorySpecIdToChildrenIds,
        isLoadingUser: isLoadingUser ?? this.isLoadingUser,
        isLoadingCategories: isLoadingCategories ?? this.isLoadingCategories,
        isUpsertingAd: isUpsertingAd ?? this.isUpsertingAd,
        isLoadingAd: isLoadingAd ?? this.isLoadingAd,
        addressSelection: addressSelection ?? this.addressSelection,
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

    final quantitativeValue = int.tryParse(
      value,
    );

    if (quantitativeValue == null) {
      return false;
    }

    final isWithinMinConstraint = minConstraint == null ? true : quantitativeValue >= minConstraint;
    final isWithinMaxConstraint = maxConstraint == null ? true : quantitativeValue <= maxConstraint;

    return isWithinMinConstraint && isWithinMaxConstraint;
  }

  bool get areRequiredCategorySpecsValid {
    if (leafCategory == null) {
      return false;
    }

    final specs = leafCategory!.specs;

    if (specs == null || specs.isEmpty) {
      return true;
    }

    for (final spec in specs) {
      if (!spec.isRequired!) {
        continue;
      }

      final isInputted = switch (spec.type) {
        CategorySpecTypeEnum.selectable => selectableCategorySpecIdToValue[spec.id] != null,
        CategorySpecTypeEnum.multiple => multipleCategorySpecIdToValues[spec.id]?.isNotEmpty ?? false,
        CategorySpecTypeEnum.quantitative => quantitativeCategorySpecIdToValue[spec.id] != null,
      };

      if (!isInputted) {
        return false;
      }

      if (spec.type == CategorySpecTypeEnum.quantitative) {
        final isValid = isQuantitativeValueValid(
          spec: spec as QuantitativeCategorySpec,
        );

        if (!isValid) {
          return false;
        }
      }
    }

    return true;
  }
}
