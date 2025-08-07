import 'phone_number_info.dart';
import 'social_info.dart';
import 'working_hours_info.dart';

class ContactInfo {
  final List<SocialInfo> socialInfos;
  final List<PhoneNumberInfo> phoneNumbers;
  final List<PhoneNumberInfo> telephones;
  final List<PhoneNumberInfo> whatsApps;
  final List<String>? telegrams;
  final List<String>? emails;
  final String website;
  final String taxId;
  final String supportLink;
  final List<WorkingHoursInfo> workingHours;

  ContactInfo({
    required this.socialInfos,
    required this.phoneNumbers,
    required this.telephones,
    required this.whatsApps,
    required this.telegrams,
    required this.emails,
    required this.website,
    required this.taxId,
    required this.supportLink,
    required this.workingHours,
  });

  factory ContactInfo.defaultObj() => ContactInfo(
        socialInfos: [],
        phoneNumbers: [],
        telephones: [],
        whatsApps: [],
        telegrams: [],
        emails: [],
        website: '',
        taxId: '',
        supportLink: '',
        workingHours: [],
      );

  factory ContactInfo.fromJson(
    Map<String, dynamic> json,
  ) =>
      ContactInfo(
        socialInfos: json['socialInfos'] == null
            ? []
            : (json['socialInfos'] as List<dynamic>)
                .map(
                  (element) => SocialInfo.fromJson(
                    element,
                  ),
                )
                .toList(),
        phoneNumbers: json['phoneNumbers'] == null
            ? []
            : (json['phoneNumbers'] as List<dynamic>)
                .map(
                  (element) => PhoneNumberInfo.fromJson(
                    element,
                  ),
                )
                .toList(),
        telephones: json['telephones'] == null
            ? []
            : (json['telephones'] as List<dynamic>)
                .map(
                  (item) => PhoneNumberInfo.fromJson(
                    item,
                  ),
                )
                .toList(),
        whatsApps: json['whatsApps'] == null
            ? []
            : (json['whatsApps'] as List<dynamic>)
                .map(
                  (element) => PhoneNumberInfo.fromJson(
                    element,
                  ),
                )
                .toList(),
        telegrams: json['telegrams'] == null
            ? null
            : (json['telegrams'] as List<dynamic>?)
                ?.map(
                  (element) => element.toString(),
                )
                .toList(),
        emails: json['emails'] == null
            ? null
            : (json['emails'] as List<dynamic>?)
                ?.map(
                  (element) => element.toString(),
                )
                .toList(),
        website: json['website'] ?? '',
        taxId: json['taxId'] ?? '',
        supportLink: json['supportLink'] ?? '',
        workingHours: json['workingHours'] == null
            ? []
            : (json['workingHours'] as List<dynamic>)
                .map(
                  (element) => WorkingHoursInfo.fromJson(
                    element,
                  ),
                )
                .toList(),
      );

  Map<String, dynamic> toJson() => {
        'socialInfos': socialInfos
            .map(
              (element) => element.toJson(),
            )
            .toList(),
        'phoneNumbers': phoneNumbers
            .map(
              (element) => element.toJson(),
            )
            .toList(),
        'telephones': telephones
            .map(
              (element) => element.toJson(),
            )
            .toList(),
        'whatsApps': whatsApps
            .map(
              (element) => element.toJson(),
            )
            .toList(),
        'telegrams': telegrams,
        'emails': emails,
        'website': website,
        'taxId': taxId,
        'supportLink': supportLink,
        'workingHours': workingHours
            .map(
              (element) => element.toJson(),
            )
            .toList(),
      };

  ContactInfo copyWith({
    List<SocialInfo>? socialInfos,
    List<PhoneNumberInfo>? phoneNumbers,
    List<PhoneNumberInfo>? telephones,
    List<PhoneNumberInfo>? whatsapps,
    List<String>? telegrams,
    List<String>? emails,
    String? website,
    String? taxId,
    String? supportLink,
    List<WorkingHoursInfo>? workingHours,
  }) =>
      ContactInfo(
        socialInfos: socialInfos ?? this.socialInfos,
        phoneNumbers: phoneNumbers ?? this.phoneNumbers,
        telephones: telephones ?? this.telephones,
        whatsApps: whatsapps ?? this.whatsApps,
        telegrams: telegrams ?? this.telegrams,
        emails: emails ?? this.emails,
        website: website ?? this.website,
        taxId: taxId ?? this.taxId,
        supportLink: supportLink ?? this.supportLink,
        workingHours: workingHours ?? this.workingHours,
      );
}
