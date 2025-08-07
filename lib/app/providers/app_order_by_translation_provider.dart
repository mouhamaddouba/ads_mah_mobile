import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/values/constants/enums/order/order_by_enum.dart';

final appOrderByTranslationProvider = Provider.family.autoDispose<String, String>(
  (ref, key) {
    final localization = ref.watch(
      appLocalizationsProvider,
    );

    final words = {
      OrderByEnum.createdAt.key: localization.createdAt,
      OrderByEnum.status.key: localization.status,
    };

    return words[key] ?? '';
  },
);
