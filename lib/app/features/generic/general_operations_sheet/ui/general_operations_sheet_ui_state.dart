import 'package:flutter/material.dart';

@immutable
class GeneralOperationSheetUiState {
  final bool withCut;
  final bool withCopy;
  final bool withPaste;
  final bool withDelete;
  final bool withEdit;
  final bool withAdd;
  final bool withShowContent;

  const GeneralOperationSheetUiState({
    required this.withCut,
    required this.withCopy,
    required this.withPaste,
    required this.withDelete,
    required this.withEdit,
    required this.withAdd,
    required this.withShowContent,
  });

  const GeneralOperationSheetUiState.defaultObj()
      : this(
          withCut: false,
          withCopy: false,
          withPaste: false,
          withDelete: false,
          withEdit: false,
          withAdd: false,
          withShowContent: false,
        );

  GeneralOperationSheetUiState copyWith({
    bool? withCut,
    bool? withCopy,
    bool? withPaste,
    bool? withDelete,
    bool? withEdit,
    bool? withAdd,
    bool? withShowContent,
  }) =>
      GeneralOperationSheetUiState(
        withCut: withCut ?? this.withCut,
        withCopy: withCopy ?? this.withCopy,
        withPaste: withPaste ?? this.withPaste,
        withDelete: withDelete ?? this.withDelete,
        withEdit: withEdit ?? this.withEdit,
        withAdd: withAdd ?? this.withAdd,
        withShowContent: withShowContent ?? this.withShowContent,
      );
}
