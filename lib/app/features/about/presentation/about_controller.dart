import 'package:ads_mah_mobile/app/features/settings/core/values/enums/settings_about_app_section_enum.dart';
import 'package:ads_mah_mobile/app/features/settings/providers/settings_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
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

  AboutUiState _onInit() => AboutUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required SettingsAboutAppSectionEnum type,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final aboutApp = await settingsService.aboutApp;

    state = state.copyWith(
      isLoading: false,
      type: type,
      content: switch (type) {
        SettingsAboutAppSectionEnum.aboutUsText => aboutApp?.aboutUsText,
        SettingsAboutAppSectionEnum.termsConditionsText => aboutApp?.termsConditionsText,
        SettingsAboutAppSectionEnum.privacyPolicyText => aboutApp?.privacyPolicyText,
      },
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}