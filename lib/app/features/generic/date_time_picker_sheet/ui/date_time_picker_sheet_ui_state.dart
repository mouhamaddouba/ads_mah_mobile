import 'package:ads_mah_mobile/app/core/extensions/datetime_extensions.dart';
import 'package:flutter/material.dart';

import '../core/enum/date_time_enum.dart';

@immutable
class DateTimePickerSheetUiState {
  final DateTimeEnum pickMode;
  final DateTime currentDateTime;
  final TimeOfDay currentTime;
  final DateTime initialValue;
  final bool withDate;
  final bool withTime;

  const DateTimePickerSheetUiState({
    required this.pickMode,
    required this.currentDateTime,
    required this.currentTime,
    required this.initialValue,
    required this.withDate,
    required this.withTime,
  });

  DateTimePickerSheetUiState.defaultObj()
      : this(
          pickMode: DateTimeEnum.time,
          currentDateTime: DateTime.now(),
          currentTime: DateTime.now().toTimeOfDay(),
          initialValue: DateTime.now(),
          withDate: true,
          withTime: true,
        );

  DateTimePickerSheetUiState copyWith({
    DateTimeEnum? pickMode,
    DateTime? currentDateTime,
    TimeOfDay? currentTime,
    DateTime? initialValue,
    bool? withDate,
    bool? withTime,
  }) =>
      DateTimePickerSheetUiState(
        pickMode: pickMode ?? this.pickMode,
        currentDateTime: currentDateTime ?? this.currentDateTime,
        currentTime: currentTime ?? this.currentTime,
        initialValue: initialValue ?? this.initialValue,
        withDate: withDate ?? this.withDate,
        withTime: withTime ?? this.withTime,
      );
}
