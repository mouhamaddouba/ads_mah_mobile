import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/error/enums/app_failures_enum.dart';
import 'package:ads_mah_mobile/app/core/network/enums/app_status_code_enums.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/app_days_enum.dart';
import 'package:ads_mah_mobile/app/features/auth_info/core/values/enums/auth_info_preferred_method_contact_info_enum.dart';
import 'package:ads_mah_mobile/app/features/auth_info/core/values/enums/auth_info_work_type_enum.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';

import '../core/values/app_strings.dart';

final appDaysTranslationProvider = Provider.family.autoDispose<String, String>(
  (ref, key) {
    final localization = ref.watch(
      appLocalizationsProvider,
    );

    final titles = {
      AppDaysEnum.saturday.key: localization.saturday,
      AppDaysEnum.sunday.key: localization.sunday,
      AppDaysEnum.monday.key: localization.monday,
      AppDaysEnum.tuesday.key: localization.tuesday,
      AppDaysEnum.wednesday.key: localization.wednesday,
      AppDaysEnum.thursday.key: localization.thursday,
      AppDaysEnum.friday.key: localization.friday,
    };

    return titles[key] ?? '';
  },
);
