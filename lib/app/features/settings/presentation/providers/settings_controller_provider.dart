import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../settings_controller.dart';
import '../ui/settings_ui_state.dart';

final settingsControllerProvider = NotifierProvider.autoDispose<SettingsController, SettingsUiState>(
  () {
    return SettingsController();
  },
);