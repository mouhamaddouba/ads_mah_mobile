import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/about_ui_state.dart';

class AboutController extends AutoDisposeNotifier<AboutUiState> {
  @override
  AboutUiState build() {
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

  AboutUiState _onInit() => const AboutUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
