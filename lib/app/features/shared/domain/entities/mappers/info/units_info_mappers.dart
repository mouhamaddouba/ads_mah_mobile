import '../../../../data/models/remote/info/units_info_dto.dart';
import '../../info/units_info.dart';

extension UnitsInfoDtoExtensions on UnitsInfoDto {
  UnitsInfo get toDomain => UnitsInfo(
        distanceUnit: distanceUnit,
        timeUnit: timeUnit,
        costUnit: costUnit,
      );
}

extension UnitsInfoExtensions on UnitsInfo {
  UnitsInfoDto get toDto => UnitsInfoDto(
        distanceUnit: distanceUnit,
        timeUnit: timeUnit,
        costUnit: costUnit,
      );
}
