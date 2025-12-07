import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';

import '../../../../categories/domain/entities/category_spec.dart';
import '../../../../categories/domain/entities/selectable_category_spec.dart';
import '../../../../categories/domain/entities/selectable_category_spec_value.dart';
import '../../../core/utils/ad_validation_utils.dart';
import '../../../core/values/enums/ad_type_enum.dart';
import '../../../core/values/enums/ads_filter_options_type_enum.dart';
import '../../../core/values/enums/ads_sort_type_enum.dart';

@immutable
class AdsFilterUiState {
  final bool isLoadingCategories;
  final List<Category> categories;
  final Map<int, Category> categoryIdToCategory;
  final Map<int, CategorySpec> categorySpecIdToCategorySpec;
  final Map<int, List<int>> selectedCategoryFilterSpecIdToChildrenDependencySpecIds;
  final Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue;
  final Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValues;
  final Map<int, Tuple2<String, String>> quantitativeCategorySpecIdToMinAndMaxValues;

  // final Set<AdTypeEnum> selectedAdTypesFilter;
  final AdTypeEnum selectedAdTypeFilter;
  final AdsSortTypeEnum selectedAdSortTypeFilter;
  final String selectedAdMinPriceFilter;
  final String selectedAdMaxPriceFilter;
  final Category selectedCategoryFilter;
  final CategorySpec selectedCategorySpecFilter;
  final AdsFilterOptionsTypeEnum currentFilterOptions;

  final void Function(
    int offset,
    Category? category,
    AdTypeEnum adType,
    AdsSortTypeEnum sortType,
    double? minPrice,
    double? maxPrice,
  )? onSearch;

  List<Category> get rootCategories {
    return categories.where(
      (
        Category category,
      ) {
        return category.hierarchyRank == 1;
      },
    ).toList();
  }

  bool get isSelectedAdMinPriceFilterValid {
    if (selectedAdMinPriceFilter.isNullOrEmpty) {
      return true;
    }

    final isMinPriceValid = AdValidationUtils.isQuantitativeValueValid(
      value: selectedAdMinPriceFilter,
    );

    final isMaxPriceValid = AdValidationUtils.isQuantitativeValueValid(
      value: selectedAdMaxPriceFilter,
    );

    if (isMinPriceValid && isMaxPriceValid) {
      final minPrice = double.parse(
        selectedAdMinPriceFilter,
      );
      final maxPrice = double.parse(
        selectedAdMaxPriceFilter,
      );

      return minPrice < maxPrice;
    }

    return isMinPriceValid;
  }

  bool get isSelectedAdMaxPriceFilterValid {
    if (selectedAdMaxPriceFilter.isNullOrEmpty) {
      return true;
    }

    final isMinPriceValid = AdValidationUtils.isQuantitativeValueValid(
      value: selectedAdMinPriceFilter,
    );

    final isMaxPriceValid = AdValidationUtils.isQuantitativeValueValid(
      value: selectedAdMaxPriceFilter,
    );

    if (isMinPriceValid && isMaxPriceValid) {
      final minPrice = double.parse(
        selectedAdMinPriceFilter,
      );
      final maxPrice = double.parse(
        selectedAdMaxPriceFilter,
      );

      return minPrice < maxPrice;
    }

    return isMaxPriceValid;
  }

  bool isQuantitativeSpecValueValid({
    required String? value,
  }) {
    return AdValidationUtils.isQuantitativeValueValid(
      value: value,
    );
  }

  bool isQuantitativeSpecValueWithinConstraintsRange({
    required QuantitativeCategorySpec spec,
    required String? value,
    required bool isForMaxValue,
  }) {
    final minConstraint = spec.minValueConstraint;
    final maxConstraint = spec.maxValueConstraint;

    final hasMinConstraint = minConstraint != null;
    final hasMaxConstraint = maxConstraint != null;

    if (!isQuantitativeSpecValueValid(
      value: value,
    )) {
      return false;
    }

    if (!hasMinConstraint && !hasMaxConstraint) {
      return true;
    }

    final minAndMax = quantitativeCategorySpecIdToMinAndMaxValues[spec.id!];

    if (minAndMax == null) {
      return false;
    }

    final min = double.tryParse(
      minAndMax.value1,
    );
    final max = double.tryParse(
      minAndMax.value2,
    );

    final minDefined = min != null;
    final maxDefined = max != null;

    if (minDefined && maxDefined) {
      if (min > max) {
        return false;
      }
    }

    if (!isForMaxValue) {
      if (hasMinConstraint) {
        return !minDefined
            ? true
            : min >= minConstraint && (hasMaxConstraint ? min <= maxConstraint : true);
      }
    }

    if (isForMaxValue) {
      if (hasMaxConstraint) {
        return !maxDefined
            ? true
            : max <= maxConstraint && (hasMinConstraint ? max >= minConstraint : true);
      }
    }

    return false;
  }

  const AdsFilterUiState({
    required this.isLoadingCategories,
    required this.categories,
    required this.categoryIdToCategory,
    required this.categorySpecIdToCategorySpec,
    required this.selectedCategoryFilterSpecIdToChildrenDependencySpecIds,
    required this.selectableCategorySpecIdToValue,
    required this.multipleCategorySpecIdToValues,
    required this.quantitativeCategorySpecIdToMinAndMaxValues,
    required this.selectedAdTypeFilter,
    required this.selectedAdSortTypeFilter,
    required this.selectedAdMinPriceFilter,
    required this.selectedAdMaxPriceFilter,
    required this.selectedCategoryFilter,
    required this.selectedCategorySpecFilter,
    required this.currentFilterOptions,
    required this.onSearch,
  });

  AdsFilterUiState.defaultObj()
      : this(
          isLoadingCategories: true,
          categories: const [],
          categoryIdToCategory: const {},
          categorySpecIdToCategorySpec: const {},
          selectedCategoryFilterSpecIdToChildrenDependencySpecIds: const {},
          selectableCategorySpecIdToValue: const {},
          multipleCategorySpecIdToValues: const {},
          quantitativeCategorySpecIdToMinAndMaxValues: const {},
          selectedAdTypeFilter: AdTypeEnum.values.first,
          selectedAdSortTypeFilter: AdsSortTypeEnum.popular,
          selectedAdMinPriceFilter: '',
          selectedAdMaxPriceFilter: '',
          selectedCategoryFilter: Category.defaultObj().copyWith(
            hierarchyRank: 0,
          ),
          selectedCategorySpecFilter: SelectableCategorySpec.defaultObj().copyWith(
            id: -1,
          ),
          currentFilterOptions: AdsFilterOptionsTypeEnum.values.first,
          onSearch: null,
        );

  AdsFilterUiState copyWith({
    bool? isLoadingCategories,
    List<Category>? categories,
    Map<int, Category>? categoryIdToCategory,
    Map<int, CategorySpec>? categorySpecIdToCategorySpec,
    Map<int, List<int>>? selectedCategoryFilterSpecIdToChildrenDependencySpecIds,
    Map<int, SelectableCategorySpecValue>? selectableCategorySpecIdToValue,
    Map<int, Set<SelectableCategorySpecValue>>? multipleCategorySpecIdToValues,
    Map<int, Tuple2<String, String>>? quantitativeCategorySpecIdToMinAndMaxValues,
    AdTypeEnum? selectedAdTypeFilter,
    AdsSortTypeEnum? selectedAdSortTypeFilter,
    String? selectedAdMinPriceFilter,
    String? selectedAdMaxPriceFilter,
    Category? selectedCategoryFilter,
    CategorySpec? selectedCategorySpecFilter,
    AdsFilterOptionsTypeEnum? currentFilterOptions,
    void Function(
      int offset,
      Category? category,
      AdTypeEnum adType,
      AdsSortTypeEnum sortType,
      double? minPrice,
      double? maxPrice,
    )? onSearch,
  }) =>
      AdsFilterUiState(
        isLoadingCategories: isLoadingCategories ?? this.isLoadingCategories,
        categories: categories ?? this.categories,
        categoryIdToCategory: categoryIdToCategory ?? this.categoryIdToCategory,
        categorySpecIdToCategorySpec: categorySpecIdToCategorySpec ?? this.categorySpecIdToCategorySpec,
        selectedCategoryFilterSpecIdToChildrenDependencySpecIds:
            selectedCategoryFilterSpecIdToChildrenDependencySpecIds ??
                this.selectedCategoryFilterSpecIdToChildrenDependencySpecIds,
        selectableCategorySpecIdToValue:
            selectableCategorySpecIdToValue ?? this.selectableCategorySpecIdToValue,
        multipleCategorySpecIdToValues:
            multipleCategorySpecIdToValues ?? this.multipleCategorySpecIdToValues,
        quantitativeCategorySpecIdToMinAndMaxValues: quantitativeCategorySpecIdToMinAndMaxValues ??
            this.quantitativeCategorySpecIdToMinAndMaxValues,
        selectedAdTypeFilter: selectedAdTypeFilter ?? this.selectedAdTypeFilter,
        selectedAdSortTypeFilter: selectedAdSortTypeFilter ?? this.selectedAdSortTypeFilter,
        selectedAdMinPriceFilter: selectedAdMinPriceFilter ?? this.selectedAdMinPriceFilter,
        selectedAdMaxPriceFilter: selectedAdMaxPriceFilter ?? this.selectedAdMaxPriceFilter,
        selectedCategoryFilter: selectedCategoryFilter ?? this.selectedCategoryFilter,
        selectedCategorySpecFilter: selectedCategorySpecFilter ?? this.selectedCategorySpecFilter,
        currentFilterOptions: currentFilterOptions ?? this.currentFilterOptions,
        onSearch: onSearch ?? this.onSearch,
      );
}