import '../../../../data/models/remote/info/contact_time_dto.dart';
import '../../info/contact_time.dart';

extension ContactTimeDtoExtensions on ContactTimeDto {
  ContactTime get toDomain => ContactTime(
        day: day,
        from: from,
        to: to,
      );
}

extension ContactTimeDtoListExtensions on List<ContactTimeDto> {
  List<ContactTime> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}

extension ContactTimeExtensions on ContactTime {
  ContactTimeDto get toDto => ContactTimeDto(
        day: day,
        from: from,
        to: to,
      );
}

extension ContactTimeListExtensions on List<ContactTime> {
  List<ContactTimeDto> get toDtoList => map(
        (element) => element.toDto,
      ).toList();
}
