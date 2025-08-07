import '../../../../data/models/remote/info/contact_info_dto.dart';
import '../../info/contact_info.dart';
import 'phone_number_info_mappers.dart';
import 'social_info_mappers.dart';
import 'working_hours_mappers.dart';

extension ContactInfoDtoExtensions on ContactInfoDto {
  ContactInfo get toDomain => ContactInfo(
        socialInfos: socialInfos.toDomainList,
        telephones: telephones.toDomainList,
        phoneNumbers: phoneNumbers.toDomainList,
        whatsApps: whatsApps.toDomainList,
        telegrams: telegrams,
        emails: emails,
        website: website,
        taxId: taxId,
        supportLink: supportLink,
        workingHours: workingHours.toDomainList,
      );
}

extension ContactInfoExtensions on ContactInfo {
  ContactInfoDto get toDto => ContactInfoDto(
        socialInfos: socialInfos.toDtoList,
        telephones: telephones.toDtoList,
        phoneNumbers: phoneNumbers.toDtoList,
        whatsApps: whatsApps.toDtoList,
        telegrams: telegrams,
        emails: emails,
        website: website,
        taxId: taxId,
        supportLink: supportLink,
        workingHours: workingHours.toDtoList,
      );
}

extension ContactInfoListExtensions on List<ContactInfo> {
  List<ContactInfoDto> get toDtoList => map(
        (element) => element.toDto,
      ).toList();
}
