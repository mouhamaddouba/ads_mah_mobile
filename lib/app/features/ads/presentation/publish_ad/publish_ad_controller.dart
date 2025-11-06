import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category_spec.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/graph_ql/categories/graph_ql_categories_queries.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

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
    // maybe later we need to only retrieve the user just before clicking publish
    // await refreshAuthUser();

    await getCategories(
      onSuccess: (
        String message,
      ) async {},
      onFailure: (
        String message,
        DialogTypeEnum dialogTypeEnum,
      ) async {},
    );

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    updateSelectedCategory(
      category: Category.chooseCategory(
        hierarchyRank: state.categories.first.hierarchyRank,
        title: localizations.chooseCategory,
      ),
    );
  }

  /// region Steps
  Future<void> step01Next() async {
    goToNextStep();
  }

  Future<void> step02Next() async {
    goToNextStep();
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
        all: true,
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

        state = state.copyWith(
          categories: categories,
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

  // Future<void> refreshAuthUser() async {
  //   final authService = ref.read(
  //     authServiceProvider,
  //   );
  //
  //   final user = await authService.getAuthUserData();
  //
  //   state = state.copyWith(
  //     user: user!.copyWith(),
  //     userBeforeUpdate: user.copyWith(),
  //     isLoadingUser: false,
  //   );
  // }

  // Future<void> updateUser({
  //   required AuthUserData? user,
  // }) async {
  //   if (user == state.user) {
  //     return;
  //   }
  //
  //   state = state.copyWith(
  //     user: user,
  //   );
  // }

  void updateAd({
    required Ad? ad,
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

    current.removeWhere(
      (key, _) => key > category.hierarchyRank,
    );

    current[category.hierarchyRank] = category;

    state = state.copyWith(
      selectedCategoryLevelToCategory: current,
    );

    print(state.selectedCategoryLevelToCategory);
  }

  void updateCategorySpecValue({
    required CategorySpec spec,
    required dynamic value,
  }) {
    if (value == state.categorySpecIdToValue[spec.id]) {
      return;
    }

    final current = Map<int, dynamic>.from(
      state.categorySpecIdToValue,
    );

    current[spec.id] = value;

    final isSpecValueSetToNull = value == null;
    final isSpecDependantOnAnotherSpec = spec.dependantOnCategorySpecId != null;
    final isSpecDependantOnSpecValueSelected = current[spec.dependantOnCategorySpecId] != null;

    // if (value == null) {
    //   final dependents = state.leafCategory?.specs?.where((s) => s.dependantOnCategorySpecId == spec.id).toList() ?? [];
    //   for (final dependent in dependents) {
    //     current.remove(dependent.id);
    //   }
    // }

    state = state.copyWith(
      selectedCategorySpecIdToValue: current,
    );

    print(state.categorySpecIdToValue);
  }

  ///endregion Events
}