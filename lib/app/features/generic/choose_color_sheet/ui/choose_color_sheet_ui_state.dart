import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../view_models/color_view_model.dart';

@immutable
class ChooseColorSheetUiState {
  final List<ColorViewModel> viewModels;
  final Color? selectedValue;

  const ChooseColorSheetUiState({
    required this.viewModels,
    required this.selectedValue,
  });

  const ChooseColorSheetUiState.defaultObj()
      : this(
          viewModels: const [],
          selectedValue: null,
        );

  ChooseColorSheetUiState copyWith({
    List<ColorViewModel>? viewModels,
    Color? selectedValue,
  }) =>
      ChooseColorSheetUiState(
        viewModels: viewModels ?? this.viewModels,
        selectedValue: selectedValue ?? this.selectedValue,
      );
}
