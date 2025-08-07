import '../../../../data/models/remote/info/working_hours_info_dto.dart';
import '../../info/working_hours_info.dart';

extension WorkingHoursInfoDtoExtensions on WorkingHoursInfoDto {
  WorkingHoursInfo get toDomain => WorkingHoursInfo(
        dayOfWeek: dayOfWeek,
        openTime: openTime,
        closeTime: closeTime,
      );
}

extension WorkingHoursInfoExtensions on WorkingHoursInfo {
  WorkingHoursInfoDto get toDto => WorkingHoursInfoDto(
        dayOfWeek: dayOfWeek,
        openTime: openTime,
        closeTime: closeTime,
      );
}

extension WorkingHoursInfoDtoListExtensions on List<WorkingHoursInfoDto> {
  List<WorkingHoursInfo> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}

extension WorkingHoursInfoListExtensions on List<WorkingHoursInfo> {
  List<WorkingHoursInfoDto> get toDtoList => map(
        (element) => element.toDto,
      ).toList();
}
