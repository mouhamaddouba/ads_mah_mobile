import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../categories/domain/entities/category.dart';
import '../../domain/use_cases/categories_get_all_use_case.dart' as get_all_use_case;
import '../../providers/categories_get_all_use_case_provider.dart';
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

  void afterViewReady({
    required bool forceRefresh,
    required List<CategoryViewModel> viewModels,
    required String? categoryTypeId,
    required String? parentId,
    required String? storeId,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      forceRefresh: forceRefresh,
      viewModels: viewModels.isEmpty
          ? null
          : [
              ...viewModels,
            ],
      isLoading: viewModels.isEmpty ? null : false,
      categoryTypeId: categoryTypeId,
      parentId: parentId,
      storeId: storeId,
    );

    if (forceRefresh) {
      getAll(
        onFailure: onFailure,
      );
    }
  }

  void getAll({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final categoriesGetAllUseCase = ref.read(
      categoriesGetAllUseCaseProvider,
    );

    state = state.copyWith(
      isLoading: !state.isPaging,
    );

    final result = await categoriesGetAllUseCase.call(
      get_all_use_case.Params(
        pageSize: state.paging.pageSize,
        pageNumber: state.paging.pageNumber,
        withPaging: state.paging.withPaging,
        categoryTypeId: state.categoryTypeId,
        parentId: state.parentId,
        storeId: state.storeId,
        search: state.search,
        isFavorite: null,
      ),
    );

    result.fold(
      (Failure failure) async {
        state = state.copyWith(
          isLoading: false,
          isPaging: false,
          viewModels: [],
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<List<Category>> dataState) async {
        if (dataState.failure != null) {
          await onFailure(
            dataState.failure?.message ?? '',
            DialogTypeEnum.warning,
          );
        }

        if (dataState is DoneState) {
          List<CategoryViewModel> newDataList = [];

          if (state.paging.nextPage != -1) {
            newDataList = state.viewModels;
          }

          final newViewModels = <CategoryViewModel>[];

          for (final category in dataState.data) {
            newViewModels.add(
              CategoryViewModel(
                data: category,
                isSelected: false,
              ),
            );
          }

          newDataList.addAll(
            newViewModels,
          );

          state = state.copyWith(
            viewModels: newDataList,
            paging: dataState.paging,
            isLoading: false,
            isPaging: false,
          );
        }
      },
    );
  }

  void refresh({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      isPaging: false,
      viewModels: CategoryViewModel.defaultObj().mockData,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  Future<void> selectCategory({
    required int index,
  }) async {
    final viewModels = [
      ...state.viewModels,
    ];

    var viewModel = viewModels[index];

    final indexOfOldSelectedItem = viewModels.indexWhere(
      (element) => element.isSelected,
    );

    if (indexOfOldSelectedItem != -1) {
      viewModels[indexOfOldSelectedItem] = viewModels[indexOfOldSelectedItem].copyWith(
        isSelected: false,
      );
    }

    viewModel = viewModel.copyWith(
      isSelected: true,
    );

    viewModels[index] = viewModel;

    state = state.copyWith(
      viewModels: [
        ...viewModels,
      ],
      category: viewModel.data,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}