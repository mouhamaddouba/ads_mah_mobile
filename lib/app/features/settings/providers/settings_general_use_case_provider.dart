import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/settings_general_use_case.dart';
import 'settings_repository_provider.dart';

final settingsGeneralUseCaseProvider = Provider.autoDispose<SettingsGeneralUseCase>(
  (ref) {
    final settingsRepository = ref.read(
      settingsRepositoryProvider,
    );

    return SettingsGeneralUseCase(
      repository: settingsRepository,
    );
  },
);
