import 'package:ads_mah_mobile/app/features/shared/domain/entities/mappers/info/phone_number_info_mappers.dart';

import '../../../../data/models/remote/info/person_info_dto.dart';
import '../../info/person_info.dart';

extension PersonInfoDtoExtensions on PersonInfoDto {
  PersonInfo get toDomain => PersonInfo(
        name: name,
        phoneNumbers: phoneNumbers.toDomainList,
      );
}

extension PersonInfoExtensions on PersonInfo {
  PersonInfoDto get toDto => PersonInfoDto(
        name: name,
        phoneNumbers: phoneNumbers.toDtoList,
      );
}

extension PersonInfoListExtensions on List<PersonInfo> {
  List<PersonInfoDto> get toDtoList => map(
        (element) => element.toDto,
      ).toList();
}
