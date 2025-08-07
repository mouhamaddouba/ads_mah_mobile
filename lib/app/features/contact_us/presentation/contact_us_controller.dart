import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/contact_us_ui_state.dart';

class ContactUsController extends AutoDisposeNotifier<ContactUsUiState> {
  @override
  ContactUsUiState build() {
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

  ContactUsUiState _onInit() => const ContactUsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
