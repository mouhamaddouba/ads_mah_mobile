import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/categories/presentation/categories/routing/categories_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/category.dart';
import '../../providers/categories_service_provider.dart';
import 'ui/categories_ui_state.dart';
import 'view_models/category_view_model.dart';

class CategoriesController extends AutoDisposeNotifier<CategoriesUiState> {
  @override
  CategoriesUiState build() {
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

  CategoriesUiState _onInit() => CategoriesUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    final List<Category>? categories,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    if (categories != null) {
      state = state.copyWith(
        isLoadingCategoryViewModels: false,
        viewModels: categories.map(
          (
            Category category,
          ) {
            return CategoryViewModel(
              data: category,
            );
          },
        ).toList(),
      );
      return;
    }

    await _getRootCategories(
      onSuccess: onSuccess,
      onFailure: onFailure,
    );
  }

  void toAdsSearch({
    required int categoryId,
  }) {
    //TODO: Currently testing if tracking will update automatically without pop scope thing
    ref.categoriesToAdsSearch(
      categoryId: categoryId,
    );
  }

  Future<void> _getRootCategories({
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
    final result = await categoriesService.getAll(
      categoryIdField: true,
      categoryTitleField: true,
      categoryImageUrlField: true,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingCategoryViewModels: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        List<Category> categories,
      ) async {
        state = state.copyWith(
          isLoadingCategoryViewModels: false,
          viewModels: categories.map(
            (
              Category category,
            ) {
              return CategoryViewModel(
                data: category,
              );
            },
          ).toList(),
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  ///endregion Events
}