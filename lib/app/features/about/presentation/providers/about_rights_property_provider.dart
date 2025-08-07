import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final aboutRightsPropertyProvider = Provider.autoDispose<String>(
  (ref) {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    return '${localizations.rightsProperty} ${DateTime.now().year} NOVERS';
  },
);
