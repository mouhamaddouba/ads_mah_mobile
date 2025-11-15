import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../categories/domain/entities/category.dart';
import '../../domain/use_cases/categories_get_all_use_case.dart' as get_all_use_case;
import '../../providers/categories_get_all_use_case_provider.dart';
import 'ui/categories_select_ui_state.dart';
import 'view_models/category_select_view_model.dart';

class CategoriesSelectController extends AutoDisposeNotifier<CategoriesSelectUiState> {
  @override
  CategoriesSelectUiState build() {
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

  CategoriesSelectUiState _onInit() => CategoriesSelectUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required String? categoryTypeId,
    required String? parentId,
    required String? storeId,
    required bool? isTabMode,
    required bool isMultiple,
    required void Function(
      List<Category> categories,
    )? onDataReady,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      categoryTypeId: categoryTypeId,
      parentId: parentId,
      storeId: storeId,
      isTabMode: isTabMode,
      isMultiple: isMultiple,
    );

    // Called in build listener
    getAll(
      onFailure: onFailure,
      onDataReady: onDataReady,
    );
  }

  void getAll({
    required void Function(
      List<Category> categories,
    )? onDataReady,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final categoriesGetAllUseCase = ref.read(
      categoriesGetAllUseCaseProvider,
    );

    final localization = ref.read(
      appLocalizationsProvider,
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
        onDataReady?.call(
          [],
        );

        state = state.copyWith(
          viewModels: [],
          isLoading: false,
          isPaging: false,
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

          state = state.copyWith(
            viewModels: [],
            isPaging: false,
            isLoading: false,
          );
        }

        if (dataState is DoneState) {
          onDataReady?.call(
            dataState.data,
          );

          List<CategorySelectViewModel> newDataList = [];

          if (state.paging.nextPage != -1) {
            newDataList = state.viewModels;
          }

          final newViewModels = <CategorySelectViewModel>[
            // CategorySelectViewModel(
            //   data: Category.defaultObj().copyWith(
            //     name: localization.all,
            //   ),
            //   isSelected: true,
            // ),
          ];

          for (final category in dataState.data) {
            newViewModels.add(
              CategorySelectViewModel(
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
    required void Function(
      List<Category> categories,
    )? onDataReady,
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
      viewModels: CategorySelectViewModel.defaultObj().mockData,
    );

    getAll(
      onFailure: onFailure,
      onDataReady: (
        List<Category> categories,
      ) {
        return onDataReady?.call(
          categories,
        );
      },
    );
  }

  Future<void> select({
    required int index,
  }) async {
    final viewModels = [
      ...state.viewModels,
    ];

    var viewModel = viewModels[index];

    // final isSelectingAll = viewModel.data.id.isEmpty;

    if (!state.isMultiple) {
      for (var i = 0; i < viewModels.length; i++) {
        viewModels[i] = viewModels[i].copyWith(
          isSelected: false,
        );
      }

      viewModel = viewModel.copyWith(
        isSelected: true,
      );

      viewModels[index] = viewModel;
    } else {
      for (var i = 0; i < viewModels.length; i++) {
        // if (isSelectingAll) {
        //   viewModels[i] = viewModels[i].copyWith(
        //     isSelected: false,
        //   );
        // } else {
        //   if (viewModels[i].data.id.isEmpty) {
        //     viewModels[i] = viewModels[i].copyWith(
        //       isSelected: false,
        //     );
        //   }
        // }
      }

      viewModel = viewModel.copyWith(
        isSelected: !viewModel.isSelected,
      );

      viewModels[index] = viewModel;

      final selectedCount = viewModels
          .where(
            (element) => element.isSelected,
          )
          .length;

      if (selectedCount == 0) {
        for (int i = 0; i < viewModels.length; i++) {
          // if (viewModels[i].data.id.isEmpty) {
          //   viewModels[i] = viewModels[i].copyWith(
          //     isSelected: true,
          //   );
          // }
        }
      }
    }

    final categoriesSelected = viewModels
        .where(
          (element) => element.isSelected,
        )
        .map(
          (element) => element.data,
        )
        .toList();

    state = state.copyWith(
      viewModels: [
        ...viewModels,
      ],
      selectedCategories: [
        ...categoriesSelected,
      ],
    );
  }

  void updateParentId({
    required String? value,
    required void Function(
      List<Category> categories,
    )? onDataReady,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    if (value == state.parentId) {
      return;
    }

    state = state.copyWith(
      parentId: value,
    );

    getAll(
      onDataReady: onDataReady,
      onFailure: onFailure,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}