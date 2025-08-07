import 'dart:ui';

import 'package:ads_mah_mobile/l10n/app_localization.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localization_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/core/storage/app_storage.dart';
import '../../app/core/storage/app_storage_provider.dart';

final localeProvider = StateProvider<Locale>(
  (ref) {
    final appStorage = ref.read(
      appStorageProvider,
    );

    final appLocalizations = ref.read(
      appLocalizationProvider,
    );

    final locale = appStorage.read<String>(
      key: AppStorageKeys.localeKey,
      defaultValue: AppLocalization.arabicLocale,
    );

    return appLocalizations.getLocale(
      locale: locale,
    );
  },
);
