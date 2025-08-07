import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/bank_info.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/units_info.dart';

import 'setting_app_urls.dart';
import 'setting_social.dart';
import 'setting_statuses.dart';

class SettingGeneral {
  final bool emailConfirmationRequired;
  final bool phoneNumberConfirmationRequired;
  final String contactUsEmail;
  final Map<String, dynamic> privacyPolicy;
  final Map<String, dynamic> termsAndConditions;
  final Map<String, dynamic> aboutApp;
  final List<SettingSocial> socials;
  final SettingAppUrls appUrls;
  final String currency;
  final List<BankInfo> bankInfos;
  final UnitsInfo unitsInfo;
  final double? priceFactor;
  final bool shouldConsiderStore;
  final SettingStatuses statuses;

  SettingGeneral({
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

  factory SettingGeneral.defaultObj() => SettingGeneral(
        emailConfirmationRequired: true,
        phoneNumberConfirmationRequired: false,
        contactUsEmail: '',
        privacyPolicy: const {},
        termsAndConditions: const {},
        aboutApp: const {},
        socials: [],
        appUrls: SettingAppUrls(
          telegram: null,
          whatsApp: null,
          googlePlay: null,
          appStore: null,
        ),
        currency: '',
        bankInfos: [],
        unitsInfo: UnitsInfo.defaultObj(),
        priceFactor: 1.0,
        shouldConsiderStore: true,
        statuses: SettingStatuses.defaultObj(),
      );

  SettingGeneral copyWith({
    bool? emailConfirmationRequired,
    bool? phoneNumberConfirmationRequired,
    int? freeExpirationDays,
    String? contactUsEmail,
    Map<String, String>? privacyPolicy,
    Map<String, String>? termsAndConditions,
    Map<String, String>? aboutApp,
    List<SettingSocial>? socials,
    SettingAppUrls? appUrls,
    String? currency,
    List<BankInfo>? bankInfos,
    UnitsInfo? unitsInfo,
    double? priceFactor,
    bool? shouldConsiderStore,
    SettingStatuses? statuses,
  }) =>
      SettingGeneral(
        emailConfirmationRequired: emailConfirmationRequired ?? this.emailConfirmationRequired,
        phoneNumberConfirmationRequired: phoneNumberConfirmationRequired ?? this.phoneNumberConfirmationRequired,
        contactUsEmail: contactUsEmail ?? this.contactUsEmail,
        privacyPolicy: privacyPolicy ?? this.privacyPolicy,
        termsAndConditions: termsAndConditions ?? this.termsAndConditions,
        aboutApp: aboutApp ?? this.aboutApp,
        socials: socials ?? this.socials,
        appUrls: appUrls ?? this.appUrls,
        currency: currency ?? this.currency,
        bankInfos: bankInfos ?? this.bankInfos,
        unitsInfo: unitsInfo ?? this.unitsInfo,
        priceFactor: priceFactor ?? this.priceFactor,
        shouldConsiderStore: shouldConsiderStore ?? this.shouldConsiderStore,
        statuses: statuses ?? this.statuses,
      );

  factory SettingGeneral.fromJson(
    Map<String, dynamic> json,
  ) =>
      SettingGeneral(
        emailConfirmationRequired: json['emailConfirmationRequired'],
        phoneNumberConfirmationRequired: json['phoneNumberConfirmationRequired'],
        contactUsEmail: json['contactUsEmail'] ?? '',
        privacyPolicy: json['privacyPolicy'],
        termsAndConditions: json['termsAndConditions'],
        aboutApp: json['aboutApp'],
        socials: (json['socials'] as List<dynamic>)
            .map(
              (item) => SettingSocial.fromJson(
                item,
              ),
            )
            .toList(),
        appUrls: SettingAppUrls.fromJson(
          json['appUrls'],
        ),
        currency: json['currency'],
        bankInfos: (json['bankInfos'] as List<dynamic>)
            .map(
              (item) => BankInfo.fromJson(
                item,
              ),
            )
            .toList(),
        unitsInfo: json['unitsInfo'] == null
            ? UnitsInfo.defaultObj()
            : UnitsInfo.fromJson(
                json['unitsInfo'],
              ),
        priceFactor: double.parse(
          (json['priceFactor'] ?? 1.0).toString(),
        ),
        shouldConsiderStore: json['shouldConsiderStore'],
        statuses: json['statuses'] == null
            ? SettingStatuses.defaultObj()
            : SettingStatuses.fromJson(
                json['statuses'],
              ),
      );

  Map<String, dynamic> toJson() => {
        'emailConfirmationRequired': emailConfirmationRequired,
        'phoneNumberConfirmationRequired': phoneNumberConfirmationRequired,
        'contactUsEmail': contactUsEmail,
        'privacyPolicy': privacyPolicy,
        'termsAndConditions': termsAndConditions,
        'aboutApp': aboutApp,
        'socials': socials
            .map(
              (element) => element.toJson(),
            )
            .toList(),
        'appUrls': appUrls.toJson(),
        'currency': currency,
        'bankInfos': bankInfos
            .map(
              (element) => element.toJson(),
            )
            .toList(),
        'unitsInfo': unitsInfo.toJson(),
        'priceFactor': priceFactor,
        'shouldConsiderStore': shouldConsiderStore,
        'statuses': statuses.toJson(),
      };
}
