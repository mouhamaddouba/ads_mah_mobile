import 'package:ads_mah_mobile/app/core/error/enums/app_failures_enum.dart';
import 'package:ads_mah_mobile/app/core/network/enums/app_status_code_enums.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/app_days_enum.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/app_units_enum.dart';
import 'package:ads_mah_mobile/app/features/auth_info/core/values/enums/auth_info_preferred_method_contact_info_enum.dart';
import 'package:ads_mah_mobile/app/features/auth_info/core/values/enums/auth_info_work_type_enum.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../core/values/app_strings.dart';
import '../core/values/constants/enums/currency_enum.dart';

final appGlobalWordsTranslationProvider = Provider.family.autoDispose<String, String>(
  (ref, key) {
    final localization = ref.watch(
      appLocalizationsProvider,
    );

    final titles = {
      AppStatusCodeEnum.success.messageKey: localization.success,
      AppStatusCodeEnum.badRequest.messageKey: localization.badRequest,
      AppStatusCodeEnum.unAuthorized.messageKey: localization.unAuthorized,
      AppStatusCodeEnum.forbidden.messageKey: localization.forbidden,
      AppStatusCodeEnum.notFound.messageKey: localization.notFound,
      AppStatusCodeEnum.conflict.messageKey: localization.conflict,
      AppStatusCodeEnum.internalServerError.messageKey: localization.internalServerError,
      AppFailuresEnum.serverFailure.messageKey: localization.serverFailure,
      AppFailuresEnum.localFailure.messageKey: localization.localFailure,
      AppFailuresEnum.noInternetConnection.messageKey: localization.noInternetConnection,
      AppFailuresEnum.supportInformation.messageKey: localization.supportInformation,
      AppDaysEnum.saturday.key: localization.saturday,
      AppDaysEnum.sunday.key: localization.sunday,
      AppDaysEnum.monday.key: localization.monday,
      AppDaysEnum.tuesday.key: localization.tuesday,
      AppDaysEnum.wednesday.key: localization.wednesday,
      AppDaysEnum.thursday.key: localization.thursday,
      AppDaysEnum.friday.key: localization.friday,
      AppStrings.all: localization.all,
      AuthInfoWorkTypeEnum.owner.key: localization.owner,
      AuthInfoWorkTypeEnum.investor.key: localization.investor,
      AuthInfoPreferredMethodContactInfoEnum.telegram.key: localization.telegram,
      AuthInfoPreferredMethodContactInfoEnum.whatsapp.key: localization.whatsapp,
      AuthInfoPreferredMethodContactInfoEnum.email.key: localization.email,
      AppTimeUnitsEnum.minutes.key: localization.minute,
      CurrencyEnum.syria.key: localization.sp,
    };

    return titles[key] ?? '';
  },
);
