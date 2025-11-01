import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../l10n/providers/app_localizations_provider.dart';

final securityProtectionLevelNameProvider = Provider.family<String, int>((
  Ref ref,
  int level,
) {
  final localizations = ref.read(
    appLocalizationsProvider,
  );

  return switch (level) {
    1 => localizations.weak,
    2 => localizations.medium,
    3 => localizations.strong,
    int() => 'Error',
  };
});