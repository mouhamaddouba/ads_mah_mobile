import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/category_type.dart';
import '../../domain/use_cases/category_types_get_all_use_case.dart' as get_all_use_case;
import '../../providers/category_types_get_all_use_case_provider.dart';
import 'ui/category_types_select_ui_state.dart';
import 'view_models/category_type_select_view_model.dart';

class CategoryTypesSelectController extends Notifier<CategoryTypesSelectUiState> {
  @override
  CategoryTypesSelectUiState build() {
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

  CategoryTypesSelectUiState _onInit() => CategoryTypesSelectUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required bool? isPrimary,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    // To note refresh date on revisiting like: home page
    // if (state.viewModels.isNotEmpty) {
    //   return;
    // }

    state = state.copyWith(
      isPrimary: isPrimary,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void getAll({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final categoryTypesGetAllUseCase = ref.read(
      categoryTypesGetAllUseCaseProvider,
    );

    state = state.copyWith(
      isLoading: !state.isPaging,
    );

    final result = await categoryTypesGetAllUseCase.call(
      get_all_use_case.Params(
        pageSize: state.paging.pageSize,
        pageNumber: state.paging.pageNumber,
        withPaging: state.paging.withPaging,
        search: state.search,
        isPrimary: state.isPrimary,
      ),
    );

    result.fold(
      (Failure failure) async {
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
      
      (DataState<List<CategoryType>> dataState) async {
        if (dataState.failure != null) {
          await onFailure(
            dataState.failure?.message ?? '',
            DialogTypeEnum.warning,
          );
        }

        if (dataState is DoneState) {
          List<CategoryTypeSelectViewModel> newDataList = [];

          if (state.paging.nextPage != -1) {
            newDataList = state.viewModels;
          }

          final newViewModels = <CategoryTypeSelectViewModel>[];

          for (final categoryType in dataState.data) {
            newViewModels.add(
              CategoryTypeSelectViewModel(
                data: categoryType,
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
      viewModels: CategoryTypeSelectViewModel.defaultObj().mockData,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  Future<void> select({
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
      categoryType: viewModel.data,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
