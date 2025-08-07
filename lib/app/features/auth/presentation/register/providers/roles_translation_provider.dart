import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';

import '../../../core/values/enums/auth_roles_enum.dart';

final rolesTranslationProvider = Provider.family.autoDispose<String, String>(
  (ref, key) {
    final localization = ref.watch(
      appLocalizationsProvider,
    );

    final words = {
      AuthRolesEnum.agent.key: localization.agent,
      AuthRolesEnum.owner.key: localization.owner,
      AuthRolesEnum.buyer.key: localization.buyer,
    };

    return words[key] ?? '';
  },
);
