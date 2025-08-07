import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/code_scanner_ui_state.dart';

class CodeScannerController extends AutoDisposeNotifier<CodeScannerUiState> {
  @override
  CodeScannerUiState build() {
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

  CodeScannerUiState _onInit() => CodeScannerUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {}

  void updateCode({
    required String? value,
  }) {
    if (value == state.code) {
      return;
    }

    state = state.copyWith(
      code: value,
    );
  }

  void updateTorchState() {
    state = state.copyWith(
      isFlashOn: !state.isFlashOn,
    );
  }

  void toggleIsFrontCamera() {
    state = state.copyWith(
      isFrontCamera: !state.isFrontCamera,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
