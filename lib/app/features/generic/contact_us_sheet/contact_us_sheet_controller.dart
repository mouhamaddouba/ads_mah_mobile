import 'package:ads_mah_mobile/app/features/settings/domain/entities/setting_social.dart';
import 'package:ads_mah_mobile/app/features/settings/providers/settings_service_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/contact_us_sheet_ui_state.dart';

class ContactUsSheetController extends AutoDisposeNotifier<ContactUsSheetUiState> {
  @override
  ContactUsSheetUiState build() {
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

  ContactUsSheetUiState _onInit() => ContactUsSheetUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void prepareInitialData() {
    state = state.copyWith(
      socials: [
        ..._prepareSocials(),
      ],
    );
  }

  ///endregion Events

  ///region Private functions

  List<SettingSocial> _prepareSocials() {
    final settingsService = ref.read(
      settingsServiceProvider,
    );

    return settingsService.general.socials;
  }

  ///endregion Private functions
}
