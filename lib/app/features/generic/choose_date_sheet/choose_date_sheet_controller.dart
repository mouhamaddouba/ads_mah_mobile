import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'core/enum/date_types_enum.dart';
import 'ui/choose_date_sheet_ui_state.dart';
import 'view_model/date_type_view_model.dart';

class ChooseDateSheetController extends AutoDisposeNotifier<ChooseDateSheetUiState> {
  @override
  ChooseDateSheetUiState build() {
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

  ChooseDateSheetUiState _onInit() => ChooseDateSheetUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required String? dateType,
    required DateTime? startDate,
    required DateTime? endDate,
  }) async {
    state = state.copyWith(
      dateType: dateType,
      startDate: startDate,
      endDate: endDate,
    );

    prepareDateTypesViewModels(
      dateType: dateType ?? AppDatesEnum.today.key,
    );
  }

  void prepareDateTypesViewModels({
    required String dateType,
  }) {
    final dateTypeViewModels = AppDatesEnum.values
        .map(
          (element) => DateTypeViewModel(
            data: element,
            isSelected: element.key == dateType,
          ),
        )
        .toList();

    state = state.copyWith(
      viewModels: [
        ...dateTypeViewModels,
      ],
    );
  }

  void generateEndDate({
    required String dateType,
  }) {
    final now = DateTime.now();

    final isCustom = dateType == AppDatesEnum.custom.key;

    state = state.copyWith(
      startDate: isCustom ? now : null,
      clearStartDate: !isCustom,
      endDate: isCustom ? now : null,
      clearEndDate: !isCustom,
    );
  }

  void updateDateType({
    required String value,
  }) {
    if (value == state.dateType) {
      return;
    }

    state = state.copyWith(
      dateType: value,
    );
  }

  Future<void> selectDateType({
    required int index,
  }) async {
    final viewModels = [
      ...state.viewModels,
    ];

    var dateTypeViewModel = viewModels[index];

    final indexOfOldSelectedItem = viewModels.indexWhere(
      (element) => element.isSelected,
    );

    if (indexOfOldSelectedItem != -1) {
      viewModels[indexOfOldSelectedItem] = viewModels[indexOfOldSelectedItem].copyWith(
        isSelected: false,
      );
    }

    dateTypeViewModel = dateTypeViewModel.copyWith(
      isSelected: true,
    );

    viewModels[index] = dateTypeViewModel;

    generateEndDate(
      dateType: dateTypeViewModel.data.key,
    );

    state = state.copyWith(
      viewModels: [
        ...viewModels,
      ],
      dateType: dateTypeViewModel.data.key,
    );
  }

  void updateStartDate({
    required DateTime? value,
  }) {
    if (value == state.startDate) {
      return;
    }

    state = state.copyWith(
      startDate: value,
    );
  }

  void updateEndDate({
    required DateTime? value,
  }) {
    if (value == state.endDate) {
      return;
    }

    state = state.copyWith(
      endDate: value,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions}
}
