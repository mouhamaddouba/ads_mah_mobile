import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../categories/domain/entities/category_spec.dart';
import '../../../categories/domain/entities/selectable_category_spec_value.dart';
import '../../core/values/enums/ad_type_enum.dart';
import '../../core/values/enums/ads_filter_options_type_enum.dart';
import '../../core/values/enums/ads_sort_type_enum.dart';
import '../../../generic/location_selector/domain/entities/location_models.dart';
import '../../domain/entities/ads_filter_data.dart';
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
    required AdsFilterData data,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    // ref.updateLastSeenStatus();

    state = state.copyWith(
      data: data,
    );
  }

  void _mapSelectedCategoryFilterSpecIdToChildrenDependencySpecIds() {
    final selectedCategoryFilterSpecIdToChildrenDependencySpecIds = <int, List<int>>{};

    if (state.data.selectedCategoryFilter.specs.isNullOrEmpty) {
      return;
    }

    for (final spec in state.data.selectedCategoryFilter.specs!) {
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
      data: state.data.copyWith(
        selectedCategoryFilterSpecIdToChildrenDependencySpecIds: selectedCategoryFilterSpecIdToChildrenDependencySpecIds,
      ),
    );

    // AppPrintUtils.appPrint('spec id to children ids: $selectedCategoryFilterSpecIdToChildrenDependencySpecIds');
  }

  void _clearDependencySpecs({
    required int parentSpecId,
    required Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue,
    required Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValue,
  }) {
    final childrenIds = state.data.selectedCategoryFilterSpecIdToChildrenDependencySpecIds[parentSpecId];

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
      ...state.data.selectableCategorySpecIdToValue,
    };

    if (value == state.data.selectableCategorySpecIdToValue[specId]) {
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
        ...state.data.multipleCategorySpecIdToValues,
      },
    );

    state = state.copyWith(
      data: state.data.copyWith(
        selectableCategorySpecIdToValue: current,
      ),
    );

    // AppPrintUtils.appPrint(state.selectableCategorySpecIdToValue);
  }

  void updateMultipleCategorySpecValue({
    required int specId,
    required SelectableCategorySpecValue value,
    bool reset = false,
  }) {
    final current = {
      ...state.data.multipleCategorySpecIdToValues,
    };

    final currentSet = Set<SelectableCategorySpecValue>.from(
      current[specId] ?? <SelectableCategorySpecValue>{},
    );

    if (reset) {
      current[specId] = <SelectableCategorySpecValue>{};
    }
    if (!reset) {
      if (state.data.multipleCategorySpecIdToValues[specId]?.contains(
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
        ...state.data.selectableCategorySpecIdToValue,
      },
      multipleCategorySpecIdToValue: current,
    );

    state = state.copyWith(
      data: state.data.copyWith(
        multipleCategorySpecIdToValues: current,
      ),
    );

    // AppPrintUtils.appPrint(state.multipleCategorySpecIdToValues);
  }

  void updateQuantitativeCategorySpecMinAndMaxValues({
    required int specId,
    String? min,
    String? max,
  }) {
    final current = Map<int, Tuple2<String, String>>.from(
      state.data.quantitativeCategorySpecIdToMinAndMaxValues,
    );

    current[specId] = Tuple2(
      min ?? current[specId]?.value1 ?? '',
      max ?? current[specId]?.value2 ?? '',
    );

    state = state.copyWith(
      data: state.data.copyWith(
        quantitativeCategorySpecIdToMinAndMaxValues: current,
      ),
    );

    // AppPrintUtils.appPrint(state.quantitativeCategorySpecIdToMinAndMaxValues);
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
      data: state.data.copyWith(
        selectedAdTypeFilter: adType,
      ),
    );
  }

  void updateSelectedAdSortTypeFilter({
    required AdsSortTypeEnum adSortType,
  }) {
    state = state.copyWith(
      data: state.data.copyWith(
        selectedAdSortTypeFilter: adSortType,
      ),
    );
  }

  void updateSelectedAdMinPriceFilter({
    required String price,
  }) {
    state = state.copyWith(
      data: state.data.copyWith(
        selectedAdMinPriceFilter: price,
      ),
    );
  }

  void updateSelectedAdMaxPriceFilter({
    required String price,
  }) {
    state = state.copyWith(
      data: state.data.copyWith(
        selectedAdMaxPriceFilter: price,
      ),
    );
  }

  void updateSelectedCategoryFilter({
    required Category category,
  }) {
    state = state.copyWith(
      data: state.data.copyWith(
        selectedCategoryFilter: category,
      ),
    );

    _mapSelectedCategoryFilterSpecIdToChildrenDependencySpecIds();
  }

  void updateSelectedCategorySpecFilter({
    required CategorySpec spec,
  }) {
    state = state.copyWith(
      data: state.data.copyWith(
        selectedCategorySpecFilter: spec,
      ),
    );
  }

  void updateCurrentFilterOptions({
    required AdsFilterOptionsTypeEnum currentFilterOptions,
  }) {
    if (state.data.currentFilterOptions == currentFilterOptions) {
      return;
    }

    state = state.copyWith(
      data: state.data.copyWith(
        currentFilterOptions: currentFilterOptions,
      ),
    );
  }

  void updateAddressSelection({
    required LocationSelection selection,
  }) {
    state = state.copyWith(
      data: state.data.copyWith(
        addressSelection: selection,
      ),
    );
  }

  void clear() {
    state = state.copyWith(
      data: state.data.copyWith(
        selectedAdTypeFilter: AdTypeEnum.values.first,
        selectedAdSortTypeFilter: AdsSortTypeEnum.values.first,
        selectedAdMinPriceFilter: '',
        selectedAdMaxPriceFilter: '',
        selectedCategoryFilter: Category.defaultObj().copyWith(
          hierarchyRank: 0,
        ),
        selectedCategorySpecFilter: SelectableCategorySpec.defaultObj().copyWith(
          id: -1,
        ),
        selectableCategorySpecIdToValue: const {},
        multipleCategorySpecIdToValues: const {},
        quantitativeCategorySpecIdToMinAndMaxValues: const {},
        selectedCategoryFilterSpecIdToChildrenDependencySpecIds: const {},
      ),
    );
  }

  ///endregion Events
}
