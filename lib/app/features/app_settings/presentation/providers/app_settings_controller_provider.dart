import 'package:ads_mah_mobile/app/features/app_settings/presentation/ui/app_settings_ui_state.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_settings_controller.dart';

final appSettingsControllerProvider = NotifierProvider<AppSettingsController, AppSettingsUiState>(
  () {
    return AppSettingsController();
  },
);
