import 'package:flutter/material.dart';

@immutable
class TextSheetUiState {
  final String title;
  final String text;
  final bool isEnabled;

  const TextSheetUiState({
    required this.title,
    required this.text,
    required this.isEnabled,
  });

  static TextSheetUiState defaultObj() => TextSheetUiState(
        title: '',
        text: '',
        isEnabled: true,
      );

  TextSheetUiState copyWith({
    String? title,
    String? text,
    bool? isEnabled,
  }) =>
      TextSheetUiState(
        title: title ?? this.title,
        text: text ?? this.text,
        isEnabled: isEnabled ?? this.isEnabled,
      );
}
