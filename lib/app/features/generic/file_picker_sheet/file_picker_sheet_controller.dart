import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/file_picker_sheet_ui_state.dart';

class FilePickerSheetController extends AutoDisposeNotifier<FilePickerSheetUiState> {
  @override
  FilePickerSheetUiState build() {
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

  FilePickerSheetUiState _onInit() => const FilePickerSheetUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
