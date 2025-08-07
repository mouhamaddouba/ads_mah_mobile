import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/l10n/app_localization.dart';

import 'locale_provider.dart';

final isRtlProvider = StateProvider<bool>(
  (ref) {
    final locale = ref.watch(
      localeProvider,
    );

    final rtlLanguagesCodes = [
      AppLocalization.arabicLang,
    ];

    return rtlLanguagesCodes.contains(
      locale.languageCode,
    );
  },
);
