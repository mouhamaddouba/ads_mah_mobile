import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'core/enum/date_time_enum.dart';
import 'ui/date_time_picker_sheet_ui_state.dart';

class DateTimePickerSheetController extends AutoDisposeNotifier<DateTimePickerSheetUiState> {
  @override
  DateTimePickerSheetUiState build() {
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

  DateTimePickerSheetUiState _onInit() => DateTimePickerSheetUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required DateTimeEnum pickMode,
    required DateTime? initialValue,
    required bool withDate,
    required bool withTime,
  }) {
    state = state.copyWith(
      pickMode: pickMode,
      currentDateTime: initialValue,
      withDate: withDate,
      withTime: withTime,
      // pickMode: !withTime ? DateTimeEnum.date : DateTimeEnum.time,
    );
  }

  void changeCurrentDateTime({
    DateTime? date,
    TimeOfDay? time,
  }) {
    var currentDateTime = state.currentDateTime;
    var currentTime = state.currentTime;

    if (date != null) {
      currentDateTime = DateTime(
        date.year,
        date.month,
        date.day + 1,
        currentTime.hour,
        currentTime.minute,
      );
    } else if (time != null) {
      // currentTime = time;

      currentDateTime = DateTime(
        currentDateTime.year,
        currentDateTime.month,
        currentDateTime.day,
        time.hour,
        time.minute,
      );
    }
    state = state.copyWith(
      currentDateTime: currentDateTime,
    );
  }

  void updatePickMode({
    required DateTimeEnum pickMode,
  }) {
    state = state.copyWith(
      pickMode: pickMode,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions}
}
