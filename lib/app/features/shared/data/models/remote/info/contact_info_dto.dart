import 'phone_number_info_dto.dart';
import 'social_info_dto.dart';
import 'working_hours_info_dto.dart';

class ContactInfoDto {
  final List<SocialInfoDto> socialInfos;
  final List<PhoneNumberInfoDto> phoneNumbers;
  final List<PhoneNumberInfoDto> telephones;
  final List<PhoneNumberInfoDto> whatsApps;
  final List<String>? telegrams;
  final List<String>? emails;
  final String website;
  final String taxId;
  final String supportLink;
  final List<WorkingHoursInfoDto> workingHours;

  ContactInfoDto({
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

  factory ContactInfoDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      ContactInfoDto(
        socialInfos: json['socialInfos'] == null
            ? []
            : (json['socialInfos'] as List<dynamic>)
                .map(
                  (element) => SocialInfoDto.fromJson(
                    element,
                  ),
                )
                .toList(),
        phoneNumbers: json['phoneNumbers'] == null
            ? []
            : (json['phoneNumbers'] as List<dynamic>)
                .map(
                  (element) => PhoneNumberInfoDto.fromJson(
                    element,
                  ),
                )
                .toList(),
        telephones: json['telephones'] == null
            ? []
            : (json['telephones'] as List<dynamic>)
                .map(
                  (item) => PhoneNumberInfoDto.fromJson(
                    item,
                  ),
                )
                .toList(),
        whatsApps: json['whatsApps'] == null
            ? []
            : (json['whatsApps'] as List<dynamic>)
                .map(
                  (element) => PhoneNumberInfoDto.fromJson(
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
                  (element) => WorkingHoursInfoDto.fromJson(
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
}
