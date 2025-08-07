import 'package:flutter/material.dart';

import '../core/enum/date_types_enum.dart';
import '../view_model/date_type_view_model.dart';

@immutable
class ChooseDateSheetUiState {
  final List<DateTypeViewModel> viewModels;
  final String dateType;
  final DateTime? startDate;
  final DateTime? endDate;

  const ChooseDateSheetUiState({
    required this.viewModels,
    required this.dateType,
    required this.startDate,
    required this.endDate,
  });

  static ChooseDateSheetUiState defaultObj() => ChooseDateSheetUiState(
        viewModels: [],
        dateType: AppDatesEnum.today.key,
        startDate: null,
        endDate: null,
      );

  ChooseDateSheetUiState copyWith({
    List<DateTypeViewModel>? viewModels,
    String? dateType,
    DateTime? startDate,
    bool clearStartDate = false,
    DateTime? endDate,
    bool clearEndDate = false,
  }) =>
      ChooseDateSheetUiState(
        viewModels: viewModels ?? this.viewModels,
        dateType: dateType ?? this.dateType,
        startDate: clearStartDate ? null : startDate ?? this.startDate,
        endDate: clearEndDate ? null : endDate ?? this.endDate,
      );
}
