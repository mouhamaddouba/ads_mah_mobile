import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/constants/ads_constants.dart';
import 'package:ads_mah_mobile/app/features/categories/core/values/enums/category_spec_type_enum.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec_value.dart';
import 'package:ads_mah_mobile/app/features/categories/providers/categories_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/ad_type_enum.dart';
import '../../core/values/enums/ads_sort_type_enum.dart';
import '../../domain/entities/ad.dart';
import '../../domain/entities/ads_filter_data.dart';
import '../../providers/ads_service_provider.dart';
import '../ads/ads_controller.dart';
import 'ui/ads_search_ui_state.dart';

class AdsSearchController extends AutoDisposeNotifier<AdsSearchUiState> {
  @override
  AdsSearchUiState build() {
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

  AdsSearchUiState _onInit() => AdsSearchUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    int? categoryId,
    int? selectableCategorySpecId,
    int? selectableCategorySpecSelectedValueId,
    String? initialSearchText,
    required AdsController adsController,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    state = state.copyWith(
      adsController: adsController,
    );

    if (initialSearchText.isNotNullOrEmpty) {
      updateAdsFilterData(
        data: state.adsFilterData.copyWith(
          selectedTitleFilter: initialSearchText,
        ),
      );
    }

    if (categoryId == null && selectableCategorySpecId == null) {
      await Future.wait(
        [
          _getAllCategories(
            onSuccess: onSuccess,
            onFailure: onFailure,
          ),
          getAllFilteredAds(
            onSuccess: onSuccess,
            onFailure: onFailure,
          ),
        ],
      );

      return;
    }

    await _getAllCategories(
      onSuccess: onSuccess,
      onFailure: onFailure,
    );

    await getAllFilteredAds(
      categoryId: categoryId,
      selectableCategorySpecId: selectableCategorySpecId,
      selectableCategorySpecSelectedValueId: selectableCategorySpecSelectedValueId,
      onSuccess: onSuccess,
      onFailure: onFailure,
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
    // if (state.adsFilterData.categories.isNotNullOrEmpty) {
    //   return;
    // }

    final categoriesService = ref.read(
      categoriesServiceProvider,
    );
    final allCategories = await categoriesService.getAll(
      allFields: true,
    );
    allCategories.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          adsFilterData: state.adsFilterData.copyWith(
            isLoadingCategories: false,
          ),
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

        final categorySpecIdToCategorySpec = _mapCategorySpecIdToCategorySpec(
          categories,
        );

        // final categoryIdToSiblingsIds = _mapCategoryIdToSiblingsIds(
        //   categories,
        // );

        state = state.copyWith(
          adsFilterData: state.adsFilterData.copyWith(
            isLoadingCategories: false,
            categories: categories,
            categoryIdToCategory: categoryIdToCategory,
            categorySpecIdToCategorySpec: categorySpecIdToCategorySpec,
            // categoryIdToSiblingsIds: categoryIdToSiblingsIds,
          ),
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

    void helper(
      List<Category> nodes,
    ) {
      for (final category in nodes) {
        categoryIdToCategory[category.id!] = category;

        if (category.children.isNotNullOrEmpty) {
          helper(
            category.children!,
          );
        }
      }
    }

    helper(
      categories,
    );

    return categoryIdToCategory;
  }

  Map<int, CategorySpec> _mapCategorySpecIdToCategorySpec(
    List<Category> categories,
  ) {
    final categorySpecIdToCategorySpec = <int, CategorySpec>{};

    void helper(
      List<Category> nodes,
    ) {
      for (final category in nodes) {
        if (category.specs != null) {
          for (final spec in category.specs!) {
            categorySpecIdToCategorySpec[spec.id!] = spec;
          }
        }

        if (category.children.isNotNullOrEmpty) {
          helper(
            category.children!,
          );
        }
      }
    }

    helper(
      categories,
    );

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

  Future<void> getAllFilteredAdsNextChunk({
    int offset = 0,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.isLoading) {
      return;
    }

    final totalCount = state.adsTotalCount;
    final currentCount = state.currentFetchedAdsCount;
    final currentChunk = state.currentFetchedAdsChunk;

    if (currentCount == totalCount && currentCount != -1) {
      return;
    }

    state = state.copyWith(
      // isLoadingFilteredAdsNextChunk: true,
      isLoadingFilteredAds: true,
    );

    final category = state.adsFilterData.selectedCategoryFilter;
    final adType = state.adsFilterData.selectedAdTypeFilter;
    final sortType = state.adsFilterData.selectedAdSortTypeFilter;
    final minPrice = double.tryParse(
      state.adsFilterData.selectedAdMinPriceFilter,
    );
    final maxPrice = double.tryParse(
      state.adsFilterData.selectedAdMaxPriceFilter,
    );

    final title = state.adsFilterData.selectedTitleFilter;

    final selectableCategorySpecIdToValue = state.adsFilterData.selectableCategorySpecIdToValue;
    final multipleCategorySpecIdToValues = state.adsFilterData.multipleCategorySpecIdToValues;
    final quantitativeCategorySpecIdToMinAndMaxValues = state.adsFilterData.quantitativeCategorySpecIdToMinAndMaxValues;

    final addressSelection = state.adsFilterData.addressSelection;
    final governorateId = addressSelection?.governorate?.id;
    final cityId = addressSelection?.city?.id;
    final areaId = addressSelection?.area?.id;

    final adsService = ref.read(
      adsServiceProvider,
    );
    final result = await adsService.getAllFiltered(
      offset: currentChunk * AdsConstants.filteredAdsChunkCount,
      category: category,
      adType: adType,
      sortType: sortType,
      minPrice: minPrice,
      maxPrice: maxPrice,
      governorateId: governorateId,
      cityId: cityId,
      areaId: areaId,
      selectableCategorySpecIdToValue: selectableCategorySpecIdToValue,
      multipleCategorySpecIdToValues: multipleCategorySpecIdToValues,
      quantitativeCategorySpecIdToMinAndMaxValues: quantitativeCategorySpecIdToMinAndMaxValues,
      title: title,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingFilteredAds: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        Tuple2<int?, List<Ad>> adsCountAndFilteredAds,
      ) async {
        final adsController = state.adsController;

        adsController.addAds(
          ads: adsCountAndFilteredAds.value2,
        );

        state = state.copyWith(
          isLoadingFilteredAds: false,
          currentFetchedAdsCount: state.currentFetchedAdsCount + adsCountAndFilteredAds.value2.length,
          currentFetchedAdsChunk: state.currentFetchedAdsChunk + 1,
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  Future<void> getAllFilteredAds({
    int? categoryId,
    int? selectableCategorySpecId,
    int? selectableCategorySpecSelectedValueId,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.isLoading) {
      return;
    }

    state = state.copyWith(
      isLoadingFilteredAds: true,
    );

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final category = categoryId != null ? state.adsFilterData.categoryIdToCategory[categoryId]! : state.adsFilterData.selectedCategoryFilter;

    final isDefinedCategory = categoryId != null;
    bool isDefinedSelectableSpec = false;
    bool isDefinedMultipleSpec = false;

    final adType = state.adsFilterData.selectedAdTypeFilter;
    final sortType = state.adsFilterData.selectedAdSortTypeFilter;
    final minPrice = double.tryParse(
      state.adsFilterData.selectedAdMinPriceFilter,
    );
    final maxPrice = double.tryParse(
      state.adsFilterData.selectedAdMaxPriceFilter,
    );

    final title = state.adsFilterData.selectedTitleFilter;

    final featuredCategorySpec = selectableCategorySpecId == null ? null : state.adsFilterData.categorySpecIdToCategorySpec[selectableCategorySpecId];

    if (featuredCategorySpec != null) {
      if (featuredCategorySpec.type == CategorySpecTypeEnum.selectable) {
        isDefinedSelectableSpec = true;
      } else if (featuredCategorySpec.type == CategorySpecTypeEnum.multiple) {
        isDefinedMultipleSpec = true;
      }
    }

    updateAdsFilterData(
      data: state.adsFilterData.copyWith(
        selectedCategoryFilter: !isDefinedCategory ? state.adsFilterData.selectedCategoryFilter : category,
        selectableCategorySpecIdToValue: !isDefinedSelectableSpec
            ? state.adsFilterData.selectableCategorySpecIdToValue
            : {
                ...state.adsFilterData.selectableCategorySpecIdToValue,
                featuredCategorySpec!.id!: (featuredCategorySpec as SelectableCategorySpec).values!.firstWhere(
                      (SelectableCategorySpecValue value) => value.id == selectableCategorySpecSelectedValueId,
                    ),
              },
        multipleCategorySpecIdToValues: !isDefinedMultipleSpec
            ? state.adsFilterData.multipleCategorySpecIdToValues
            : {
                ...state.adsFilterData.multipleCategorySpecIdToValues,
                featuredCategorySpec!.id!: {
                  (featuredCategorySpec as SelectableCategorySpec).values!.firstWhere(
                        (SelectableCategorySpecValue value) => value.id == selectableCategorySpecSelectedValueId,
                      ),
                },
              },
      ),
    );

    final selectableCategorySpecIdToValue = state.adsFilterData.selectableCategorySpecIdToValue;
    final multipleCategorySpecIdToValues = state.adsFilterData.multipleCategorySpecIdToValues;
    final quantitativeCategorySpecIdToMinAndMaxValues = state.adsFilterData.quantitativeCategorySpecIdToMinAndMaxValues;

    final addressSelection = state.adsFilterData.addressSelection;
    final governorateId = addressSelection?.governorate?.id;
    final cityId = addressSelection?.city?.id;
    final areaId = addressSelection?.area?.id;

    final adsService = ref.read(
      adsServiceProvider,
    );
    final result = await adsService.getAllFiltered(
      offset: 0,
      category: category,
      adType: adType,
      sortType: sortType,
      minPrice: minPrice,
      maxPrice: maxPrice,
      governorateId: governorateId,
      cityId: cityId,
      areaId: areaId,
      selectableCategorySpecIdToValue: selectableCategorySpecIdToValue,
      multipleCategorySpecIdToValues: multipleCategorySpecIdToValues,
      quantitativeCategorySpecIdToMinAndMaxValues: quantitativeCategorySpecIdToMinAndMaxValues,
      title: title,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        final adsController = state.adsController;

        adsController.updateAds(
          ads: [],
        );
        adsController.updateTitle(
          title: '',
        );
        adsController.updateAdsCount(
          adsCount: 0,
        );
        adsController.updateActiveFilters(
          activeFilters: [],
        );

        state = state.copyWith(
          isLoadingFilteredAds: false,
          adsTotalCount: -1,
          currentFetchedAdsCount: -1,
          currentFetchedAdsChunk: -1,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        Tuple2<int?, List<Ad>> adsCountAndFilteredAds,
      ) async {
        final specsFilters = <String>[];

        final specs = category.specs;

        if (specs.isNotNullOrEmpty) {
          for (final spec in specs!) {
            if (spec.type == CategorySpecTypeEnum.selectable) {
              final selectableSpec = spec as SelectableCategorySpec;
              final selectedValue = selectableCategorySpecIdToValue[selectableSpec.id!];

              if (selectedValue == null) {
                continue;
              }

              specsFilters.add(
                '${selectableSpec.title}: ${selectedValue.value}',
              );
            } else if (spec.type == CategorySpecTypeEnum.multiple) {
              final multipleSpec = spec as SelectableCategorySpec;
              final selectedValues = multipleCategorySpecIdToValues[multipleSpec.id!];

              if (selectedValues.isNullOrEmpty) {
                continue;
              }

              final valuesCombinedString = selectedValues!.map(
                (
                  SelectableCategorySpecValue value,
                ) {
                  return value.value;
                },
              ).join(
                ', ',
              );

              specsFilters.add(
                '${multipleSpec.title}: $valuesCombinedString',
              );
            } else if (spec.type == CategorySpecTypeEnum.quantitative) {
              final quantitativeSpec = spec as QuantitativeCategorySpec;
              final selectedMinAndMax = quantitativeCategorySpecIdToMinAndMaxValues[quantitativeSpec.id!];

              final hasMin = (selectedMinAndMax?.value1).isNotNullOrEmpty;
              final hasMax = (selectedMinAndMax?.value2).isNotNullOrEmpty;

              if (!hasMin && !hasMax) {
                continue;
              }

              final measurementUnit = quantitativeSpec.measurementUnit;
              final measurementUnitText = measurementUnit == null ? '' : ' $measurementUnit';

              final minMaxString = () {
                if (hasMin && !hasMax) {
                  return '${localizations.minimum} ${selectedMinAndMax!.value1}$measurementUnitText';
                } else if (hasMax && !hasMin) {
                  return '${localizations.maximum} ${selectedMinAndMax!.value2}$measurementUnitText';
                } else if (hasMin && hasMax) {
                  return '[${selectedMinAndMax!.value1} - ${selectedMinAndMax!.value2}]$measurementUnitText';
                }
              }();

              specsFilters.add(
                '${quantitativeSpec.title}: $minMaxString',
              );
            }
          }
        }

        final adsController = state.adsController;

        adsController.updateAds(
          ads: adsCountAndFilteredAds.value2,
        );
        adsController.updateTitle(
          title:
              '${localizations.classifiedAdsFor} ${(category.id == -1 || category.title.isNullOrEmpty) ? localizations.allCategories : category.title}',
        );
        adsController.updateAdsCount(
          adsCount: adsCountAndFilteredAds.value1,
        );
        adsController.updateActiveFilters(
          activeFilters: [
            '${localizations.adType}: ${switch (adType) {
              AdTypeEnum.supply => localizations.supply,
              AdTypeEnum.demand => localizations.demand,
            }}',
            '${localizations.sortBy}: ${switch (sortType) {
              AdsSortTypeEnum.popular => localizations.popular,
              AdsSortTypeEnum.latest => localizations.latest,
              AdsSortTypeEnum.oldest => localizations.oldest,
              AdsSortTypeEnum.priceAscending => localizations.priceAscending,
              AdsSortTypeEnum.priceDescending => localizations.priceDescending,
              AdsSortTypeEnum.saveLatest => localizations.latestSaved,
              AdsSortTypeEnum.saveOldest => localizations.oldestSaved,
            }}',
            if (minPrice != null) '${localizations.minimumPrice}: $minPrice ${localizations.sp}',
            if (maxPrice != null) '${localizations.maximumPrice}: $maxPrice ${localizations.sp}',
            ...specsFilters,
          ],
        );

        // final currentFetchedAdsCount = min<int>(
        //   AdsConstants.filteredAdsChunkCount,
        //   adsCountAndFilteredAds.value2.length,
        // );

        state = state.copyWith(
          isLoadingFilteredAds: false,
          adsTotalCount: adsCountAndFilteredAds.value1,
          currentFetchedAdsCount: adsCountAndFilteredAds.value2.length,
          currentFetchedAdsChunk: 1,
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  void updateAdsFilterData({
    required AdsFilterData data,
  }) {
    if (state.adsFilterData == data) {
      return;
    }

    state = state.copyWith(
      adsFilterData: data,
    );
  }

  ///endregion Events
}
