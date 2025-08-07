import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/general_operations_sheet_ui_state.dart';

class GeneralOperationSheetController extends AutoDisposeNotifier<GeneralOperationSheetUiState> {
  @override
  GeneralOperationSheetUiState build() {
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

  GeneralOperationSheetUiState _onInit() => const GeneralOperationSheetUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required bool withCut,
    required bool withCopy,
    required bool withPaste,
    required bool withDelete,
    required bool withEdit,
    required bool withAdd,
    required bool withShowContent,
  }) {
    state = state.copyWith(
      withCut: withCut,
      withCopy: withCopy,
      withPaste: withPaste,
      withDelete: withDelete,
      withEdit: withEdit,
      withAdd: withAdd,
      withShowContent: withShowContent,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
