import 'dart:typed_data';

import 'package:flutter/foundation.dart' show immutable;

@immutable
class ImageEditorUiState {
  final Uint8List imageBytes;
  final String caption;

  const ImageEditorUiState({
    required this.imageBytes,
    required this.caption,
  });

  ImageEditorUiState.defaultObj()
      : this(
          imageBytes: Uint8List(
            0,
          ),
          caption: '',
        );

  ImageEditorUiState copyWith({
    Uint8List? imageBytes,
    String? caption,
  }) =>
      ImageEditorUiState(
        imageBytes: imageBytes ?? this.imageBytes,
        caption: caption ?? this.caption,
      );
}
