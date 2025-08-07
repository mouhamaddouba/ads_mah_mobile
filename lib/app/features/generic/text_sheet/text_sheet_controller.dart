import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/text_sheet_ui_state.dart';

class TextSheetController extends AutoDisposeNotifier<TextSheetUiState> {
  @override
  TextSheetUiState build() {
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

  TextSheetUiState _onInit() => TextSheetUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required String? title,
    required String text,
    required bool? isEnabled,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      title: title,
      text: text,
      isEnabled: isEnabled,
    );
  }

  void updateText({
    required String value,
  }) {
    if (value == state.text) {
      return;
    }

    state = state.copyWith(
      text: value,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions}
}
