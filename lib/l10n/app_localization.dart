import 'dart:ui';

import 'package:ads_mah_mobile/l10n/providers/locale_provider.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app/core/storage/app_storage.dart';
import '../app/core/storage/app_storage_provider.dart';
import 'providers/locale_name_provider.dart';

@immutable
class AppLocalization {
  static AppLocalization? _instance;

  final AppStorage appStorage;
  final Ref ref;

  ///region Languages Keys

  static const arabicLang = 'ar';
  static const arabicCountry = 'SA';
  static const arabicLocale = '${arabicLang}_$arabicCountry'; // 'ar_SA'

  static const englishLang = 'en';
  static const englishCountry = 'US';
  static const englishLocale = '${englishLang}_$englishCountry'; // 'en_US'

  ///endregion Languages Keys

  const AppLocalization._({
    required this.appStorage,
    required this.ref,
  });

  static AppLocalization getInstance({
    required AppStorage appStorage,
    required Ref ref,
  }) {
    _instance ??= AppLocalization._(
      appStorage: appStorage,
      ref: ref,
    );

    return _instance!;
  }

  Future<void> changeLocale({
    required String localeKey,
  }) async {
    await appStorage.write(
      key: AppStorageKeys.localeKey,
      value: localeKey,
    );

    final lang = localeKey
        .split(
          '_',
        )
        .first;

    if (lang == arabicLang) {
      await appStorage.write(
        key: AppStorageKeys.isRTL,
        value: true,
      );
    } else {
      await appStorage.write(
        key: AppStorageKeys.isRTL,
        value: false,
      );
    }

    final localeNameNotifier = ref.read(
      localeNameProvider.notifier,
    );
    localeNameNotifier.state = localeKey;

    final locale = getLocale(
      locale: localeKey,
    );

    final localeNotifier = ref.read(
      localeProvider.notifier,
    );
    localeNotifier.state = locale;
  }

  String getLocaleKey() {
    final appStorage = ref.read(
      appStorageProvider,
    );

    final locale = appStorage.read<String>(
      key: AppStorageKeys.localeKey,
      defaultValue: AppLocalization.arabicLocale,
    );
    return locale;
  }

  Locale getLocale({
    required String locale,
  }) {
    return Locale.fromSubtags(
      scriptCode: '_',
      languageCode: locale.split('_').first,
      countryCode: locale.split('_').last,
    );
  }
}
