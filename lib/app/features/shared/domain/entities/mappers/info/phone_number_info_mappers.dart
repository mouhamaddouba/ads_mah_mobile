import '../../../../data/models/remote/info/phone_number_info_dto.dart';
import '../../info/phone_number_info.dart';

extension PhoneNumberInfoDtoExtensions on PhoneNumberInfoDto {
  PhoneNumberInfo get toDomain => PhoneNumberInfo(
        countryCode: countryCode,
        phoneNumber: phoneNumber,
      );
}

extension PhoneNumberInfoDtoListExtensions on List<PhoneNumberInfoDto> {
  List<PhoneNumberInfo> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}

extension PhoneNumberInfoExtensions on PhoneNumberInfo {
  PhoneNumberInfoDto get toDto => PhoneNumberInfoDto(
        countryCode: countryCode,
        phoneNumber: phoneNumber,
      );
}

extension PhoneNumberInfoListExtensions on List<PhoneNumberInfo> {
  List<PhoneNumberInfoDto> get toDomainList => map(
        (element) => element.toDto,
      ).toList();

  List<PhoneNumberInfoDto> get toDtoList => map(
        (element) => element.toDto,
      ).toList();
}
