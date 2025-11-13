import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category_spec.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/graph_ql/categories/graph_ql_categories_queries.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../@application/categories/domain/entities/selectable_category_spec.dart';
import '../../../@application/categories/domain/entities/selectable_category_spec_value.dart';
import '../../core/values/enums/publish_ad/publish_ad_step_enum.dart';
import '../../domain/entities/ad.dart';
import 'ui/publish_ad_ui_state.dart';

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
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    await Future.wait(
      [
        getAuthUserData(
          onSuccess: (
            String message,
          ) async {},
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {},
        ),
        getCategories(
          onSuccess: (
            String message,
          ) async {},
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {},
        ),
      ],
    );
  }

  /// region Steps
  Future<void> step01Next() async {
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
    // create ad
  }

  Future<void> step05Back() async {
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

  Future<void> getAuthUserData({
    int? parentCategoryId,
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

    final user = await authService.getAuthUserData();

    state = state.copyWith(
      isLoadingUser: false,
      user: user,
    );
  }

  Future<void> getCategories({
    int? parentCategoryId,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final isDoingOperation = state.isDoingOperation;
    if (isDoingOperation) {
      return;
    }

    state = state.copyWith(
      isLoadingCategories: true,
    );

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.query(
      customPath: '${AppUrls.serverUrl}/api',
      document: GraphQLCategoriesQueries.categories(
        allParameters: true,
      ),
      variables: {
        'parentCategoryId': parentCategoryId,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final categoriesResponse = (result['categories'] as List).cast<Map<String, dynamic>>();

        final categories = categoriesResponse.map(
          (
            Map<String, dynamic> categoryMap,
          ) {
            final category = Category.fromJson(
              categoryMap,
            );
            return category;
          },
        ).toList();

        final categoryIdToCategory = _mapCategoryIdToCategory(
          categories,
        );

        final categorySpecIdToCategorySpec = _mapCategorySpecIdToCategorySpec();

        final categoryIdToSiblingsIds = _mapCategoryIdToSiblingsIds(
          categories,
        );

        state = state.copyWith(
          categories: categories,
          categoryIdToCategory: categoryIdToCategory,
          categorySpecIdToCategorySpec: categorySpecIdToCategorySpec,
          categoryIdToSiblingsIds: categoryIdToSiblingsIds,
          isLoadingCategories: false,
        );

        await onSuccess(
          '',
        );
      },
      onFailure: (
        String message,
      ) async {
        state = state.copyWith(
          isLoadingCategories: false,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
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
    // final isDoingOperation = state.isDoingOperation;
    // if (isDoingOperation) {
    //   return;
    // }
    //
    // state = state.copyWith(
    //   isCreatingAd: true,
    // );
    //
    // final graphQLService = ref.read(
    //   graphQLServiceProvider,
    // );
    // await graphQLService.mutate(
    //   path: AppUrls.authorized,
    //   document: GraphQLAdsMutations.createAd(
    //     all: true,
    //   ),
    //   variables: {
    //     'userId': state.user.id,
    //     'categoryId': state.leafCategory!.id,
    //     'categorySpecs': state.leafCategory!.specs,
    //     'type': state.ad.type.key,
    //     'price': state.ad.price,
    //     'title': state.ad.title,
    //     'status': state.ad.status.key,
    //   },
    //   onSuccess: (
    //     Map<String, dynamic> result,
    //   ) async {
    //     final deleteUser = result['deleteUser'];
    //     final status = deleteUser?['status'] as String?;
    //     final message = deleteUser?['message'] as String?;
    //
    //     if (status == 'success') {
    //       state = state.copyWith(
    //         userBeforeUpdate: state.user,
    //         isDeletingUser: false,
    //       );
    //
    //       final localizations = ref.read(
    //         appLocalizationsProvider,
    //       );
    //
    //       await onSuccess(
    //         localizations.accountDeletedSuccessfully,
    //       );
    //
    //       final authService = ref.read(
    //         authServiceProvider,
    //       );
    //       authService.logout(
    //         onSuccess: () {},
    //         onFailure: (
    //           String message,
    //         ) async {
    //           await onFailure(
    //             message,
    //             DialogTypeEnum.error,
    //           );
    //         },
    //       );
    //     } else {
    //       state = state.copyWith(
    //         isDeletingUser: false,
    //       );
    //
    //       await onFailure(
    //         message ?? 'Data error',
    //         DialogTypeEnum.error,
    //       );
    //     }
    //     // to login
    //   },
    //   onFailure: (
    //     String message,
    //   ) async {
    //     state = state.copyWith(
    //       isDeletingUser: false,
    //     );
    //
    //     await onFailure(
    //       message,
    //       DialogTypeEnum.error,
    //     );
    //   },
    // );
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
      current[category.hierarchyRank] = category;
    }

    current.removeWhere(
      (
        int hierarchyRank,
        Category _,
      ) =>
          hierarchyRank > category.hierarchyRank,
    );

    state = state.copyWith(
      selectedCategoryLevelToCategory: current,
    );

    print(state.selectedCategoryLevelToCategory);
  }

  Map<int, Category> _mapCategoryIdToCategory(
    List<Category> categories,
  ) {
    final categoryIdToCategory = <int, Category>{};

    for (final category in categories) {
      categoryIdToCategory[category.id] = category;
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
        categorySpecIdToCategorySpec[spec.id] = spec;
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
              sibling.id)
          .toList();

      // For each category in this level, store all others as siblings
      for (final category in nodes) {
        categoryIdToSiblingsIds[category.id] = siblingIds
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
            spec.id,
          );
    }

    state = state.copyWith(
      dependencyParentCategorySpecIdToChildrenIds: dependencyParentCategorySpecIdToChildrenIds,
    );

    print('spec id to children ids: $dependencyParentCategorySpecIdToChildrenIds');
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

    final valueIsChooseSelectableCategorySpec =
        value.id == SelectableCategorySpecValue.chooseSelectableCategorySpecValueObjId;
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

    print(state.selectableCategorySpecIdToValue);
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
      final valueIsChooseSelectableCategorySpec =
          value.id == SelectableCategorySpecValue.chooseSelectableCategorySpecValueObjId;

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

    print(state.multipleCategorySpecIdToValues);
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

    print(state.quantitativeCategorySpecIdToValue);
  }

  ///endregion Events
}