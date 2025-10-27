import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../l10n/providers/app_localizations_provider.dart';
import '../core/values/constants/auth_constants.dart';

final authPasswordStrengthNameProvider = Provider.family<String, String>((
  Ref ref,
  String password,
) {
  final localizations = ref.read(
    appLocalizationsProvider,
  );

  if (password.length <= AuthConstants.weakPasswordLength) return localizations.weak;
  if (password.length <= AuthConstants.mediumPasswordLength) return localizations.medium;
  return localizations.strong;
});
