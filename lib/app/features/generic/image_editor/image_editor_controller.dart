import 'dart:typed_data';

import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/image_editor_ui_state.dart';

class ImageEditorController extends AutoDisposeNotifier<ImageEditorUiState> {
  @override
  ImageEditorUiState build() {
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

  ImageEditorUiState _onInit() => ImageEditorUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required Uint8List imageBytes,
    required String caption,
  }) {
    state = state.copyWith(
      imageBytes: imageBytes,
      caption: caption,
    );
  }

  void updateImageBytes({
    required Uint8List value,
  }) {
    if (value == state.imageBytes) {
      return;
    }

    state = state.copyWith(
      imageBytes: value,
    );
  }

  void updateCaption({
    required String value,
  }) {
    if (value == state.caption) {
      return;
    }

    state = state.copyWith(
      caption: value,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
