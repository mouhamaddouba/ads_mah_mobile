import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../l10n/providers/app_localizations_provider.dart';

final securityProtectionLevelNameProvider = Provider.family<String, String>((
  Ref ref,
  String password,
) {
  final localizations = ref.read(
    appLocalizationsProvider,
  );

  return switch (password) {
    '' => localizations.weak,
    'a' => localizations.medium,
    'b' => localizations.strong,
    String() => throw UnimplementedError(),
  };
});