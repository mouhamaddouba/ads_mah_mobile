import 'package:ads_mah_mobile/app/features/shared/domain/entities/mappers/info/contact_time_mappers.dart';

import '../../../../data/models/remote/info/preferred_contact_info_dto.dart';
import '../../info/preferred_contact_info.dart';

extension PreferredContactInfoDtoExtensions on PreferredContactInfoDto {
  PreferredContactInfo get toDomain => PreferredContactInfo(
        method: method,
        value: value,
        suitableTimes: suitableTimes.toDomainList,
      );
}

extension PreferredContactInfoExtensions on PreferredContactInfo {
  PreferredContactInfoDto get toDto => PreferredContactInfoDto(
        method: method,
        value: value,
        suitableTimes: suitableTimes.toDtoList,
      );
}

extension PreferredContactInfoListExtensions on List<PreferredContactInfo> {
  List<PreferredContactInfoDto> get toDtoList => map(
        (element) => element.toDto,
      ).toList();
}
