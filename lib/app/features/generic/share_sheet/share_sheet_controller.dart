import 'package:ads_mah_mobile/app/features/settings/domain/entities/setting_app_urls.dart';
import 'package:ads_mah_mobile/app/features/settings/providers/settings_service_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/share_sheet_ui_state.dart';

class ShareSheetController extends AutoDisposeNotifier<ShareSheetUiState> {
  @override
  ShareSheetUiState build() {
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

  ShareSheetUiState _onInit() => const ShareSheetUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void prepareInitialData() {
    state = state.copyWith(
      appUrls: _prepareAppUrls(),
    );
  }

  ///endregion Events

  ///region Private functions

  SettingAppUrls _prepareAppUrls() {
    final settingsService = ref.read(
      settingsServiceProvider,
    );

    return settingsService.general.appUrls;
  }

  ///endregion Private functions
}
