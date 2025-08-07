import '../mappers/setting_statuses_value_mappers.dart';
import '../../../data/models/remote/settings_statuses_dto.dart';
import '../setting_statuses.dart';

extension SettingsStatusesDtoExtensions on SettingsStatusesDto {
  SettingStatuses get toDomain => SettingStatuses(
        types: types,
        values: values.toDomainList,
      );
}

extension ListSettingsStatusesDtoExtensions on List<SettingsStatusesDto> {
  List<SettingStatuses> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}
