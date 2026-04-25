import 'package:ads_mah_mobile/app/core/error/failures.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_print_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_image_video_utils.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_status_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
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
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:collection/collection.dart';

import '../../core/values/enums/publish_ad/publish_ad_mode_enum.dart';
import '../../core/values/enums/publish_ad/publish_ad_step_enum.dart';
import '../../domain/entities/ad.dart';
import '../../domain/entities/ad_image.dart';
import '../../providers/ads_service_provider.dart';
import 'ui/publish_ad_ui_state.dart';
import 'widgets/views/publish_ad_save_as_draft_pop_view.dart';
import '../../../generic/location_selector/domain/entities/location_models.dart';

class PublishAdController extends AutoDisposeNotifier<PublishAdUiState> {
  @override
  PublishAdUiState build() {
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

  PublishAdUiState _onInit() => PublishAdUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    PublishAdModeEnum? mode,
    Ad? ad,
    bool isEdit = false,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    // ref.updateLastSeenStatus();

    await Future.wait(
      [
        _getAuthUserData(
          onSuccess: onSuccess,
          onFailure: onFailure,
        ),
        _getAllCategories(
          onSuccess: onSuccess,
          onFailure: onFailure,
        ),
      ],
    );

    if (ad != null) {
      state = state.copyWith(
        ad: ad,
      );

      _selectCategoryViaAd();
      _selectCategorySpecsViaAd();
      await _fetchImagesViaAd();
      _selectPriceAndGiveAwayViaAd();
      _selectAddressViaAd();

      //   final base64Images = await Future.wait(
      //     ad.images!.map(
      //       (
      //         AdImage image,
      //       ) async {
      //         return await AppImageVideoUtils.xFileToBase64DataUrl(
      //           file: image.file!,
      //         );
      //       },
      //     ),
      //   );
    }

    state = state.copyWith(
      mode: mode,
      isLoadingAd: false,
    );
  }

  void _selectCategoryViaAd() {
    final current = <int, Category>{};

    final adCategory = state.categoryIdToCategory[state.ad.category!.id!];

    Category? cat = adCategory;

    current[cat!.hierarchyRank!] = cat;

    while (cat != null) {
      if (cat.parent == null) {
        break;
      }

      cat = cat.parent;

      final category = state.categoryIdToCategory[cat?.id!]!;

      current[category.hierarchyRank!] = category;
    }

    final sorted = Map.fromEntries(
      current.entries.toList()
        ..sort(
          (a, b) => a.key.compareTo(
            b.key,
          ),
        ),
    );

    state = state.copyWith(
      selectedCategoryLevelToCategory: sorted,
    );
  }

  void _selectCategorySpecsViaAd() {
    final adSpecs = state.ad.specs;

    if (adSpecs.isNullOrEmpty) {
      return;
    }

    for (final adSpec in adSpecs!) {
      final categorySpec = state.categorySpecIdToCategorySpec[adSpec.categorySpec.id]!;

      if (categorySpec.type == CategorySpecTypeEnum.selectable) {
        final selectableSpec = categorySpec as SelectableCategorySpec;

        final value = selectableSpec.values?.firstWhereOrNull(
          (
            SelectableCategorySpecValue element,
          ) {
            return element.value == adSpec.value;
          },
        );

        if (value != null) {
          updateSelectableCategorySpecValue(
            specId: selectableSpec.id!,
            value: value,
          );
        }
      } else if (categorySpec.type == CategorySpecTypeEnum.multiple) {
        final multipleSpec = categorySpec as SelectableCategorySpec;

        final stringValues = adSpec.value
            .split(
          '،', // ، NOT ,
        )
            .map(
          (
            String value,
          ) {
            return value.trim();
          },
        ).toList();

        final values = multipleSpec.values?.where(
              (
                SelectableCategorySpecValue element,
              ) {
                return stringValues.contains(
                  element.value,
                );
              },
            ).toList() ??
            [];

        for (final value in values) {
          updateMultipleCategorySpecValue(
            specId: multipleSpec.id!,
            value: value,
          );
        }
      } else if (categorySpec.type == CategorySpecTypeEnum.quantitative) {
        final quantitativeSpec = categorySpec as QuantitativeCategorySpec;

        final value = int.tryParse(
              adSpec.value,
            )?.toString() ??
            '';

        updateQuantitativeCategorySpecValue(
          specId: quantitativeSpec.id!,
          value: value,
        );
      }
    }
  }

  Future<void> _fetchImagesViaAd() async {
    final images = state.ad.images;

    final imagesWithXFiles = images == null
        ? null
        : await Future.wait(
            images.map(
              (
                AdImage image,
              ) async {
                final uri = image.uri;

                if (uri == null) {
                  return image;
                }

                final xFile = await AppImageVideoUtils.xFileFromUrl(
                  url: uri,
                );

                return AdImage(
                  uri: uri,
                  file: xFile,
                );
              },
            ),
          );

    state = state.copyWith(
      ad: state.ad.copyWith(
        images: imagesWithXFiles,
      ),
    );
  }

  void _selectPriceAndGiveAwayViaAd() {
    final price = state.ad.price;

    if (price == null) {
      updateGiveAway(
        isGiveAway: true,
      );
    }
  }

  void _selectAddressViaAd() {
    final ad = state.ad;

    if (ad.governorate == null && ad.city == null && ad.area == null) {
      return;
    }

    final selection = LocationSelection(
      governorate: ad.governorate == null
          ? null
          : LocationGovernorate(
              id: ad.governorateId ?? ad.governorate!.id,
              name: ad.governorate!.name,
              cities: const [],
            ),
      city: ad.city == null
          ? null
          : LocationCity(
              id: ad.cityId ?? ad.city!.id,
              name: ad.city!.name,
              areas: const [],
            ),
      area: ad.area == null
          ? null
          : LocationArea(
              id: ad.areaId ?? ad.area!.id,
              name: ad.area!.name,
            ),
    );

    updateAddressSelection(
      selection: selection,
    );
  }

  Future<void> saveAsDraftPop({
    required BuildContext context,
  }) async {
    final isNotModeEdit = state.mode != PublishAdModeEnum.edit;
    final isNotLoading = !state.isLoading;
    final isNotUpsertingAd = !state.isUpsertingAd;
    final isCategoryChosen = state.leafCategory != null;
    final isTitleChosen = state.ad.isTitleValid;

    final isAbleToSaveAsDraft = isNotLoading && isNotModeEdit && isNotUpsertingAd && isCategoryChosen && isTitleChosen;

    if (!isAbleToSaveAsDraft) {
      ref.router.pop();
      return;
    }

    await context.showAlertDialog(
      dialogTypeEnum: DialogTypeEnum.neutral,
      onClose: () {},
      content: const PublishAdSaveAsDraftPopView(),
    );
  }

  /// region Steps
  Future<void> step01Next() async {
    if ((state.leafCategory?.specs).isNullOrEmpty) {
      goToStep(
        order: PublishAdStepEnum.step03.order,
      );

      return;
    }

    goToNextStep();
  }

  Future<void> step02Next() async {
    goToNextStep();
  }

  Future<void> step02Back() async {
    goToPreviousStep();
  }

  Future<void> step03Next() async {
    goToNextStep();
  }

  Future<void> step03Back() async {
    goToPreviousStep();
  }

  Future<void> step04Next() async {
    goToNextStep();
  }

  Future<void> step04Back() async {
    goToPreviousStep();
  }

  Future<void> step05Next() async {
    goToNextStep();
  }

  Future<void> step05Back() async {
    goToPreviousStep();
  }

  Future<void> step06Next({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.mode == PublishAdModeEnum.create) {
      await createAd(
        onSuccess: onSuccess,
        onFailure: onFailure,
      );
    } else {
      // Edit / Finish draft
      await editAd(
        onSuccess: onSuccess,
        onFailure: onFailure,
      );
    }
  }

  Future<void> step06Back() async {
    goToPreviousStep();
  }

  void goToStep({
    required int order,
  }) {
    state = state.copyWith(
      step: PublishAdStepEnum.values[order - 1],
    );
  }

  void goToNextStep() {
    final currentStepOrder = PublishAdStepEnum.values.indexOf(
          state.step,
        ) +
        1;

    if (currentStepOrder < PublishAdStepEnum.values.length) {
      goToStep(
        order: currentStepOrder + 1,
      );
    }
  }

  void goToPreviousStep() {
    final currentStepOrder = PublishAdStepEnum.values.indexOf(
          state.step,
        ) +
        1;

    if (currentStepOrder > 1) {
      goToStep(
        order: currentStepOrder - 1,
      );
    }
  }

  /// endregion Steps

  Future<void> _getAllCategories({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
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

        final categorySpecIdToCategorySpec = _mapCategorySpecIdToCategorySpec(
          categories,
        );

        final categoryIdToSiblingsIds = _mapCategoryIdToSiblingsIds(
          categories,
        );

        state = state.copyWith(
          isLoadingCategories: false,
          categories: categories,
          categoryIdToCategory: categoryIdToCategory,
          categorySpecIdToCategorySpec: categorySpecIdToCategorySpec,
          categoryIdToSiblingsIds: categoryIdToSiblingsIds,
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  Future<void> _getAuthUserData({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      isLoadingUser: true,
    );

    final authService = ref.read(
      authServiceProvider,
    );

    final user = await authService.user;

    state = state.copyWith(
      isLoadingUser: false,
      user: user,
    );
  }

  Future<void> createAd({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    // ref.updateLastSeenStatus();

    final localization = ref.read(
      appLocalizationsProvider,
    );

    state = state.copyWith(
      isUpsertingAd: true,
    );

    final adsService = ref.read(
      adsServiceProvider,
    );
    final result = await adsService.createAd(
      ad: state.ad.copyWith(
        category: state.leafCategory,
      ),
      selectableCategorySpecIdToValue: state.selectableCategorySpecIdToValue,
      multipleCategorySpecIdToValues: state.multipleCategorySpecIdToValues,
      quantitativeCategorySpecIdToValue: state.quantitativeCategorySpecIdToValue,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isUpsertingAd: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        bool isSuccess,
      ) async {
        if (!isSuccess) {
          state = state.copyWith(
            isUpsertingAd: false,
          );

          await onFailure(
            localization.someErrorHappened,
            DialogTypeEnum.error,
          );

          return;
        }

        await onSuccess(
          localization.adPublishedSuccessfully,
        );
      },
    );
  }

  Future<void> editAd({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    // ref.updateLastSeenStatus();

    final localization = ref.read(
      appLocalizationsProvider,
    );

    state = state.copyWith(
      isUpsertingAd: true,
    );

    final adsService = ref.read(
      adsServiceProvider,
    );
    final result = await adsService.updateAd(
      ad: state.ad.copyWith(
        category: state.leafCategory,
      ),
      selectableCategorySpecIdToValue: state.selectableCategorySpecIdToValue,
      multipleCategorySpecIdToValues: state.multipleCategorySpecIdToValues,
      quantitativeCategorySpecIdToValue: state.quantitativeCategorySpecIdToValue,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isUpsertingAd: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        bool isSuccess,
      ) async {
        if (!isSuccess) {
          state = state.copyWith(
            isUpsertingAd: false,
          );

          await onFailure(
            localization.someErrorHappened,
            DialogTypeEnum.error,
          );

          return;
        }

        await onSuccess(
          localization.adEditedSuccessfully,
        );
      },
    );
  }

  Future<void> saveAsDraft({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.isUpsertingAd) {
      return;
    }

    state = state.copyWith(
      isUpsertingAd: true,
    );

    final localization = ref.read(
      appLocalizationsProvider,
    );

    // ref.updateLastSeenStatus();

    final adsService = ref.read(
      adsServiceProvider,
    );

    final Either<Failure, bool> result;

    if (state.mode == PublishAdModeEnum.create) {
      result = await adsService.createAd(
        ad: state.ad.copyWith(
          category: state.leafCategory,
        ),
        status: AdStatusEnum.draft,
        selectableCategorySpecIdToValue: state.selectableCategorySpecIdToValue,
        multipleCategorySpecIdToValues: state.multipleCategorySpecIdToValues,
        quantitativeCategorySpecIdToValue: state.quantitativeCategorySpecIdToValue,
      );
    } else {
      // Draft
      result = await adsService.updateAd(
        ad: state.ad.copyWith(
          category: state.leafCategory,
        ),
        status: AdStatusEnum.draft,
        selectableCategorySpecIdToValue: state.selectableCategorySpecIdToValue,
        multipleCategorySpecIdToValues: state.multipleCategorySpecIdToValues,
        quantitativeCategorySpecIdToValue: state.quantitativeCategorySpecIdToValue,
      );
    }

    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isUpsertingAd: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        bool isSuccess,
      ) async {
        if (!isSuccess) {
          state = state.copyWith(
            isUpsertingAd: false,
          );

          await onFailure(
            localization.someErrorHappened,
            DialogTypeEnum.error,
          );

          return;
        }

        await onSuccess(
          localization.adSavedAsDraftSavedSuccessfully,
        );
      },
    );
  }

  void updateAd({
    required Ad ad,
  }) {
    if (ad == state.ad) {
      return;
    }

    state = state.copyWith(
      ad: ad,
    );
  }

  void updateGiveAway({
    required bool isGiveAway,
  }) {
    state = state.copyWith(
      isGiveAway: isGiveAway,
      ad: state.ad.copyWith(
        priceText: '',
      ),
    );
  }

  void updateAddressSelection({
    required LocationSelection selection,
  }) {
    state = state.copyWith(
      addressSelection: selection,
      ad: state.ad.copyWith(
        address: selection.fullAddress,
        governorateId: selection.governorate?.id,
        cityId: selection.city?.id,
        areaId: selection.area?.id,
      ),
    );
  }

  void updateSelectedCategory({
    required Category category,
  }) {
    if (category == state.selectedCategoryLevelToCategory[category.hierarchyRank]) {
      return;
    }

    final current = Map<int, Category>.from(
      state.selectedCategoryLevelToCategory,
    );

    if (category.id == Category.chooseCategoryObjId) {
      current.remove(
        category.hierarchyRank,
      );
    }
    if (category.id != Category.chooseCategoryObjId) {
      current[category.hierarchyRank!] = category;
    }

    current.removeWhere(
      (
        int hierarchyRank,
        Category _,
      ) =>
          hierarchyRank > category.hierarchyRank!,
    );

    state = state.copyWith(
      selectedCategoryLevelToCategory: current,
    );

    AppPrintUtils.appPrint(
      state.selectedCategoryLevelToCategory,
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

  void mapLeafCategorySpecToChildrenDependency() {
    final dependencyParentCategorySpecIdToChildrenIds = <int, List<int>>{};

    if ((state.leafCategory?.specs).isNullOrEmpty) {
      return;
    }

    for (final spec in state.leafCategory!.specs!) {
      if (spec is! SelectableCategorySpec) {
        continue;
      }

      final parentId = spec.parentDependencyCategorySpecId;
      if (parentId == null) {
        continue;
      }

      dependencyParentCategorySpecIdToChildrenIds
          .putIfAbsent(
            parentId,
            () => [],
          )
          .add(
            spec.id!,
          );
    }

    state = state.copyWith(
      dependencyParentCategorySpecIdToChildrenIds: dependencyParentCategorySpecIdToChildrenIds,
    );

    AppPrintUtils.appPrint('spec id to children ids: $dependencyParentCategorySpecIdToChildrenIds');
  }

  void _clearDependencySpecs({
    required int parentSpecId,
    required Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue,
    required Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValue,
  }) {
    final childrenIds = state.dependencyParentCategorySpecIdToChildrenIds[parentSpecId];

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
    if (value == state.selectableCategorySpecIdToValue[specId]) {
      return;
    }

    final current = Map<int, SelectableCategorySpecValue>.from(
      state.selectableCategorySpecIdToValue,
    );

    current[specId] = value;

    final valueIsChooseSelectableCategorySpec = value.id == SelectableCategorySpecValue.chooseSelectableCategorySpecValueObjId;
    if (valueIsChooseSelectableCategorySpec) {
      current.remove(
        specId,
      );
    }

    _clearDependencySpecs(
      parentSpecId: specId,
      selectableCategorySpecIdToValue: current,
      multipleCategorySpecIdToValue: state.multipleCategorySpecIdToValues,
    );

    state = state.copyWith(
      selectableCategorySpecIdToValue: current,
    );

    AppPrintUtils.appPrint(state.selectableCategorySpecIdToValue);
  }

  void updateMultipleCategorySpecValue({
    required int specId,
    required SelectableCategorySpecValue value,
    bool reset = false,
  }) {
    final current = Map<int, Set<SelectableCategorySpecValue>>.from(
      state.multipleCategorySpecIdToValues,
    );

    if (reset) {
      current[specId] = <SelectableCategorySpecValue>{};
    }
    if (!reset) {
      final valueIsChooseSelectableCategorySpec = value.id == SelectableCategorySpecValue.chooseSelectableCategorySpecValueObjId;

      if (!valueIsChooseSelectableCategorySpec) {
        final currentSet = Set<SelectableCategorySpecValue>.from(
          current[specId] ?? <SelectableCategorySpecValue>{},
        );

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

        current[specId] = currentSet;
      }
    }

    _clearDependencySpecs(
      parentSpecId: specId,
      selectableCategorySpecIdToValue: state.selectableCategorySpecIdToValue,
      multipleCategorySpecIdToValue: current,
    );

    state = state.copyWith(
      multipleCategorySpecIdToValues: current,
    );

    AppPrintUtils.appPrint(state.multipleCategorySpecIdToValues);
  }

  void updateQuantitativeCategorySpecValue({
    required int specId,
    required String value,
  }) {
    if (value == state.quantitativeCategorySpecIdToValue[specId]) {
      return;
    }

    final current = Map<int, String>.from(
      state.quantitativeCategorySpecIdToValue,
    );

    current[specId] = value;

    state = state.copyWith(
      quantitativeCategorySpecIdToValue: current,
    );

    AppPrintUtils.appPrint(
      state.quantitativeCategorySpecIdToValue,
    );
  }

  ///endregion Events
}
