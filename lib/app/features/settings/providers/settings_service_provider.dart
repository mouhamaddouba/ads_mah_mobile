import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../application/services/settings_service.dart';

final settingsServiceProvider = Provider.autoDispose<SettingsService>(
  (ref) {
    return SettingsService(
      ref: ref,
    );
  },
);
