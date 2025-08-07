import 'package:ads_mah_mobile/app/features/settings/data/models/remote/response/settings_general_response_dto.dart';
import '../mappers/setting_app_urls_mappers.dart';
import '../mappers/setting_social_mappers.dart';
import '../mappers/setting_statuses_mappers.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/mappers/info/bank_info_mappers.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/mappers/info/units_info_mappers.dart';
import '../setting_general.dart';

extension SettingsGeneralResponseDtoExtensions on SettingsGeneralResponseDto {
  SettingGeneral get toDomain => SettingGeneral(
        emailConfirmationRequired: emailConfirmationRequired,
        phoneNumberConfirmationRequired: phoneNumberConfirmationRequired,
        contactUsEmail: contactUsEmail,
        privacyPolicy: privacyPolicy,
        termsAndConditions: termsAndConditions,
        aboutApp: aboutApp,
        socials: socials.toDomainList,
        appUrls: appUrls.toDomain,
        currency: currency,
        bankInfos: bankInfos.toDomainList,
        unitsInfo: unitsInfo.toDomain,
        priceFactor: priceFactor,
        shouldConsiderStore: shouldConsiderStore,
        statuses: statuses.toDomain,
      );
}
