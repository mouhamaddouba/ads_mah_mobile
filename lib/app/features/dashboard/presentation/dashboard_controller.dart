import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/enum/dashboard_page_enum.dart';
import 'ui/dashboard_ui_state.dart';

class DashboardController extends Notifier<DashboardUiState> {
  @override
  DashboardUiState build() {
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

  DashboardUiState _onInit() => DashboardUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void isFullScreenEnabledDrawer() {
    state = state.copyWith(
      isDrawerExpanded: !state.isDrawerExpanded,
    );
  }

  void updateSelectedPageKey({
    required String value,
  }) {
    state = state.copyWith(
      selectedPageKey: value,
    );
  }

  void toFirsPage() {
    final isClient = true;

    final pageKey = isClient ? DashboardPageEnum.home.key : DashboardPageEnum.home.key;
    updateSelectedPageKey(
      value: pageKey,
    );
  }

// TODO: Try to use this in provider to close drawer after going to a page
// void closeDrawer({
//   required BuildContext context,
// }) {
//   Scaffold.of(
//     context,
//   ).closeDrawer();
// }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
