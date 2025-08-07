import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/constants/addresses_constants.dart';

final addressesTranslationProvider = Provider.family.autoDispose<String, String>(
  (ref, key) {
    final localization = ref.watch(
      appLocalizationsProvider,
    );

    final words = {
      AddressesConstants.currentLocation: localization.currentLocation,
    };

    return words[key] ?? '';
  },
);
