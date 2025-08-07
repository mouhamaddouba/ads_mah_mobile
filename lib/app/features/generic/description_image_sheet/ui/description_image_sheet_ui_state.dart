import 'package:flutter/material.dart';

@immutable
class DescriptionImageSheetUiState {
  final String? title;
  final String? brief;
  final String? full;
  final String? imagePath;

  const DescriptionImageSheetUiState({
    required this.title,
    required this.brief,
    required this.full,
    required this.imagePath,
  });

  const DescriptionImageSheetUiState.defaultObj()
      : this(
          title: null,
          brief: null,
          full: null,
          imagePath: null,
        );

  DescriptionImageSheetUiState copyWith({
    String? title,
    String? brief,
    String? full,
    String? imagePath,
  }) =>
      DescriptionImageSheetUiState(
        title: title ?? this.title,
        brief: brief ?? this.brief,
        full: full ?? this.full,
        imagePath: imagePath ?? this.imagePath,
      );
}
