import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/providers/categories_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../categories/domain/entities/category_spec.dart';
import '../../../categories/domain/entities/selectable_category_spec_value.dart';
import '../../core/values/enums/ad_type_enum.dart';
import '../../core/values/enums/ads_filter_options_type_enum.dart';
import '../../core/values/enums/ads_sort_type_enum.dart';
import 'ui/ads_filter_ui_state.dart';

class AdsFilterController extends Notifier<AdsFilterUiState> {
  @override
  AdsFilterUiState build() {
    ///region Lifecycle

    final state = _onInit();

    ref.onResume(
      () {
        _onResume();
      },
    );

    ref.onCancel(
      () {
        _onCancel();
      },
    );

    ref.onDispose(
      () {
        _onDispose();
      },
    );

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle

  AdsFilterUiState _onInit() => AdsFilterUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    void Function(
      int offset,
      Category? category,
      AdTypeEnum adType,
      AdsSortTypeEnum sortType,
      double? minPrice,
      double? maxPrice,
    )? onSearch,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    state = state.copyWith(
      onSearch: onSearch,
    );

    await Future.wait(
      [
        _getAllCategories(
          onSuccess: onSuccess,
          onFailure: onFailure,
        ),
      ],
    );
  }

  void search() {
    state.onSearch?.call(
      0,
      // TODO: Offset on scrolling
      state.selectedCategoryFilter,
      state.selectedAdTypeFilter,
      state.selectedAdSortTypeFilter,
      double.tryParse(
        state.selectedAdMinPriceFilter,
      ),
      double.tryParse(
        state.selectedAdMaxPriceFilter,
      ),
    );
  }

  Future<void> _getAllCategories({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.categories.isNotNullOrEmpty) {
      return;
    }

    final categoriesService = ref.read(
      categoriesServiceProvider,
    );
    final allCategories = await categoriesService.getAll(
      parentCategoryIdParameter: null,
      allFields: true,
      categoryImageUrlField: false,
      descendantCategoryImageUrlField: false,
    );
    allCategories.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingCategories: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        List<Category> categories,
      ) async {
        final categoryIdToCategory = _mapCategoryIdToCategory(
          categories,
        );

        final categorySpecIdToCategorySpec = _mapCategorySpecIdToCategorySpec();

        // final categoryIdToSiblingsIds = _mapCategoryIdToSiblingsIds(
        //   categories,
        // );

        state = state.copyWith(
          isLoadingCategories: false,
          categories: categories,
          categoryIdToCategory: categoryIdToCategory,
          categorySpecIdToCategorySpec: categorySpecIdToCategorySpec,
          // categoryIdToSiblingsIds: categoryIdToSiblingsIds,
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  Map<int, Category> _mapCategoryIdToCategory(
    List<Category> categories,
  ) {
    final categoryIdToCategory = <int, Category>{};

    for (final category in categories) {
      categoryIdToCategory[category.id!] = category;
      if (category.children != null && category.children!.isNotEmpty) {
        _mapCategoryIdToCategory(
          category.children!,
        );
      }
    }

    return categoryIdToCategory;
  }

  Map<int, CategorySpec> _mapCategorySpecIdToCategorySpec() {
    final categorySpecIdToCategorySpec = <int, CategorySpec>{};

    for (final category in state.categories) {
      if (category.specs == null || category.specs!.isEmpty) {
        continue;
      }

      for (final spec in category.specs!) {
        categorySpecIdToCategorySpec[spec.id!] = spec;
      }
    }

    return categorySpecIdToCategorySpec;
  }

  Map<int, List<int>> _mapCategoryIdToSiblingsIds(
    List<Category> children,
  ) {
    final categoryIdToSiblingsIds = <int, List<int>>{};

    void helper(
      List<Category> nodes,
    ) {
      if (nodes.isEmpty) {
        return;
      }

      final siblingIds = nodes
          .map((
            Category sibling,
          ) =>
              sibling.id!)
          .toList();

      // For each category in this level, store all others as siblings
      for (final category in nodes) {
        categoryIdToSiblingsIds[category.id!] = siblingIds
            .where(
              (
                int id,
              ) =>
                  id != category.id,
            )
            .toList();
      }

      // Recurse down
      for (final category in nodes) {
        if (category.children != null && category.children!.isNotEmpty) {
          helper(
            category.children!,
          );
        }
      }
    }

    helper(
      children,
    );
    return categoryIdToSiblingsIds;
  }

  void _mapSelectedCategoryFilterSpecIdToChildrenDependencySpecIds() {
    final selectedCategoryFilterSpecIdToChildrenDependencySpecIds = <int, List<int>>{};

    if (state.selectedCategoryFilter.specs.isNullOrEmpty) {
      return;
    }

    for (final spec in state.selectedCategoryFilter.specs!) {
      if (spec is! SelectableCategorySpec) {
        continue;
      }

      final parentId = spec.parentDependencyCategorySpecId;
      if (parentId == null) {
        continue;
      }

      selectedCategoryFilterSpecIdToChildrenDependencySpecIds
          .putIfAbsent(
            parentId,
            () => [],
          )
          .add(
            spec.id!,
          );
    }

    state = state.copyWith(
      selectedCategoryFilterSpecIdToChildrenDependencySpecIds:
          selectedCategoryFilterSpecIdToChildrenDependencySpecIds,
    );

    // print('spec id to children ids: $selectedCategoryFilterSpecIdToChildrenDependencySpecIds');
  }

  void _clearDependencySpecs({
    required int parentSpecId,
    required Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue,
    required Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValue,
  }) {
    final childrenIds = state.selectedCategoryFilterSpecIdToChildrenDependencySpecIds[parentSpecId];

    if (childrenIds == null) {
      return;
    }

    for (final childId in childrenIds) {
      selectableCategorySpecIdToValue.remove(
        childId,
      );
      multipleCategorySpecIdToValue.remove(
        childId,
      );
      _clearDependencySpecs(
        parentSpecId: childId,
        selectableCategorySpecIdToValue: selectableCategorySpecIdToValue,
        multipleCategorySpecIdToValue: multipleCategorySpecIdToValue,
      );
    }
  }

  void updateSelectableCategorySpecValue({
    required int specId,
    required SelectableCategorySpecValue value,
  }) {
    final current = {
      ...state.selectableCategorySpecIdToValue,
    };

    if (value == state.selectableCategorySpecIdToValue[specId]) {
      current.remove(
        specId,
      );
    } else {
      current[specId] = value;
    }

    _clearDependencySpecs(
      parentSpecId: specId,
      selectableCategorySpecIdToValue: current,
      multipleCategorySpecIdToValue: {
        ...state.multipleCategorySpecIdToValues,
      },
    );

    state = state.copyWith(
      selectableCategorySpecIdToValue: current,
    );

    // print(state.selectableCategorySpecIdToValue);
  }

  void updateMultipleCategorySpecValue({
    required int specId,
    required SelectableCategorySpecValue value,
    bool reset = false,
  }) {
    final current = {
      ...state.multipleCategorySpecIdToValues,
    };

    final currentSet = Set<SelectableCategorySpecValue>.from(
      current[specId] ?? <SelectableCategorySpecValue>{},
    );

    if (reset) {
      current[specId] = <SelectableCategorySpecValue>{};
    }
    if (!reset) {
      if (state.multipleCategorySpecIdToValues[specId]?.contains(
            value,
          ) ??
          false) {
        currentSet.remove(
          value,
        );
      } else {
        currentSet.add(
          value,
        );
      }
    }

    current[specId] = currentSet;

    _clearDependencySpecs(
      parentSpecId: specId,
      selectableCategorySpecIdToValue: {
        ...state.selectableCategorySpecIdToValue,
      },
      multipleCategorySpecIdToValue: current,
    );

    state = state.copyWith(
      multipleCategorySpecIdToValues: current,
    );

    // print(state.multipleCategorySpecIdToValues);
  }

  void updateQuantitativeCategorySpecMinAndMaxValues({
    required int specId,
    String? min,
    String? max,
  }) {
    final current = Map<int, Tuple2<String, String>>.from(
      state.quantitativeCategorySpecIdToMinAndMaxValues,
    );

    current[specId] = Tuple2(
      min ?? current[specId]?.value1 ?? '',
      max ?? current[specId]?.value2 ?? '',
    );

    state = state.copyWith(
      quantitativeCategorySpecIdToMinAndMaxValues: current,
    );

    // print(state.quantitativeCategorySpecIdToMinAndMaxValues);
  }

  void updateSelectedAdTypesFilter({
    required AdTypeEnum adType,
  }) {
    // if (state.selectedAdTypesFilter.contains(
    //   adType,
    // )) {
    //   state = state.copyWith(
    //     selectedAdTypesFilter: {
    //       ...state.selectedAdTypesFilter,
    //     }..remove(
    //         adType,
    //       ),
    //   );
    //   return;
    // }
    //
    // state = state.copyWith(
    //   selectedAdTypesFilter: {
    //     ...state.selectedAdTypesFilter,
    //   }..add(
    //       adType,
    //     ),
    // );

    state = state.copyWith(
      selectedAdTypeFilter: adType,
    );
  }

  void updateSelectedAdSortTypeFilter({
    required AdsSortTypeEnum adSortType,
  }) {
    state = state.copyWith(
      selectedAdSortTypeFilter: adSortType,
    );
  }

  void updateSelectedAdMinPriceFilter({
    required String price,
  }) {
    state = state.copyWith(
      selectedAdMinPriceFilter: price,
    );
  }

  void updateSelectedAdMaxPriceFilter({
    required String price,
  }) {
    state = state.copyWith(
      selectedAdMaxPriceFilter: price,
    );
  }

  void updateSelectedCategoryFilter({
    required Category category,
  }) {
    state = state.copyWith(
      selectedCategoryFilter: category,
    );

    _mapSelectedCategoryFilterSpecIdToChildrenDependencySpecIds();
  }

  void updateSelectedCategorySpecFilter({
    required CategorySpec spec,
  }) {
    state = state.copyWith(
      selectedCategorySpecFilter: spec,
    );
  }

  void updateCurrentFilterOptions({
    required AdsFilterOptionsTypeEnum currentFilterOptions,
  }) {
    if (state.currentFilterOptions == currentFilterOptions) {
      return;
    }

    state = state.copyWith(
      currentFilterOptions: currentFilterOptions,
    );
  }

  ///endregion Events
}