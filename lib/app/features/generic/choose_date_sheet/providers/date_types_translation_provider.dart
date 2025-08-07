import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';

import '../core/enum/date_types_enum.dart';

final dateTypesTranslationProvider = Provider.family.autoDispose<String, String>(
  (ref, key) {
    final localization = ref.watch(
      appLocalizationsProvider,
    );

    final words = {
      AppDatesEnum.today.key: localization.withinADay,
      AppDatesEnum.week.key: localization.withinAWeek,
      AppDatesEnum.month.key: localization.withinAMonth,
      AppDatesEnum.custom.key: localization.custom,
    };

    return words[key] ?? '';
  },
);
