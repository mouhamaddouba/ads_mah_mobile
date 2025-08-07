import 'package:ads_mah_mobile/app/features/settings/providers/settings_service_provider.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final authPhoneNumberOrEmailTitleControllerProvider = Provider.autoDispose<String>(
  (ref) {
    final localization = ref.read(
      appLocalizationsProvider,
    );

    final settingsService = ref.read(
      settingsServiceProvider,
    );

    final generalSettings = settingsService.general;

    var title = localization.phoneNumberAfterCountryCodeOrEmail;

    if (generalSettings.emailConfirmationRequired && !generalSettings.phoneNumberConfirmationRequired) {
      title = localization.email;
    }

    if (!generalSettings.emailConfirmationRequired && generalSettings.phoneNumberConfirmationRequired) {
      title = localization.phoneNumberAfterCountryCode;
    }

    return title;
  },
);
