import 'package:ads_mah_mobile/l10n/providers/locale_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../localizations/app_localizations.dart';

final appLocalizationsProvider = Provider<AppLocalizations>(
  (ref) {
    final locale = ref.watch(
      localeProvider,
    );

    // 1. initialize from the initial locale
    ref.state = lookupAppLocalizations(
      locale,
    );

    // 2. create an observer to update the state
    final observer = _LocaleObserver(
      (locales) {
        ref.state = lookupAppLocalizations(
          locale,
        );
      },
    );

    // 3. register the observer and dispose it when no longer needed
    final binding = WidgetsBinding.instance;

    binding.addObserver(
      observer,
    );

    ref.onDispose(
      () => binding.removeObserver(
        observer,
      ),
    );

    // 4. return the state
    return ref.state;
  },
);

/// observer used to notify the caller when the locale changes
class _LocaleObserver extends WidgetsBindingObserver {
  _LocaleObserver(
    this._didChangeLocales,
  );

  final void Function(
    List<Locale>? locales,
  )
  _didChangeLocales;

  @override
  void didChangeLocales(List<Locale>? locales) {
    _didChangeLocales(
      locales,
    );
  }
}
