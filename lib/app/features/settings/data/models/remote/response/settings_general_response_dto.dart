import 'dart:convert';

import 'package:ads_mah_mobile/app/features/settings/data/models/remote/settings_app_url_dto.dart';
import 'package:ads_mah_mobile/app/features/settings/data/models/remote/settings_social_dto.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/remote/info/bank_info_dto.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/remote/info/units_info_dto.dart';

import '../settings_statuses_dto.dart';

class SettingsGeneralResponseDto {
  final bool emailConfirmationRequired;
  final bool phoneNumberConfirmationRequired;
  final String contactUsEmail;
  final Map<String, dynamic> privacyPolicy;
  final Map<String, dynamic> termsAndConditions;
  final Map<String, dynamic> aboutApp;
  final List<SettingsSocialDto> socials;
  final SettingsAppUrlsDto appUrls;
  final String currency;
  final List<BankInfoDto> bankInfos;
  final UnitsInfoDto unitsInfo;
  final double priceFactor;
  final bool shouldConsiderStore;
  final SettingsStatusesDto statuses;

  SettingsGeneralResponseDto({
    required this.emailConfirmationRequired,
    required this.phoneNumberConfirmationRequired,
    required this.contactUsEmail,
    required this.privacyPolicy,
    required this.termsAndConditions,
    required this.aboutApp,
    required this.socials,
    required this.appUrls,
    required this.currency,
    required this.bankInfos,
    required this.unitsInfo,
    required this.priceFactor,
    required this.shouldConsiderStore,
    required this.statuses,
  });

  factory SettingsGeneralResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      SettingsGeneralResponseDto(
        emailConfirmationRequired: json['emailConfirmationRequired'],
        phoneNumberConfirmationRequired: json['phoneNumberConfirmationRequired'],
        contactUsEmail: json['contactUsEmail'] ?? '',
        privacyPolicy: json['privacyPolicy'] == null
            ? null
            : jsonDecode(
                json['privacyPolicy'],
              ),
        termsAndConditions: json['termsAndConditions'] == null
            ? null
            : jsonDecode(
                json['termsAndConditions'],
              ),
        aboutApp: json['aboutApp'] == null
            ? null
            : jsonDecode(
                json['aboutApp'],
              ),
        socials: (json['socials'] as List<dynamic>)
            .map(
              (item) => SettingsSocialDto.fromJson(
                item,
              ),
            )
            .toList(),
        appUrls: SettingsAppUrlsDto.fromJson(
          json['appUrls'],
        ),
        currency: json['currency'] ?? '',
        bankInfos: (json['bankInfos'] as List<dynamic>?)
                ?.map(
                  (item) => BankInfoDto.fromJson(
                    item,
                  ),
                )
                .toList() ??
            [],
        unitsInfo: json['unitsInfo'] == null
            ? UnitsInfoDto.defaultObj()
            : UnitsInfoDto.fromJson(
                json['unitsInfo'],
              ),
        priceFactor: double.parse(
          (json['priceFactor'] ?? 1.0).toString(),
        ),
        shouldConsiderStore: json['shouldConsiderStore'],
        statuses: json['statuses'] == null
            ? SettingsStatusesDto.defaultObj()
            : SettingsStatusesDto.fromJson(
                json['statuses'],
              ),
      );
}
