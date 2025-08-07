import '../../../data/models/remote/settings_statuses_value_dto.dart';
import '../setting_statuses_value.dart';

extension SettingStatusesValueDtoExtensions on SettingsStatusesValueDto {
  SettingStatusesValue get toDomain => SettingStatusesValue(
        key: key,
        icon: icon,
        isForAdmin: isForAdmin,
        isForFinish: isForFinish,
        isForDeliveryBoy: isForDeliveryBoy,
        isForVendor: isForVendor,
        isForDeliveryBoyFilters: isForDeliveryBoyFilters,
        isForVendorFilters: isForVendorFilters,
        isForClientFilters: isForClientFilters,
        canDelete: canDelete,
        isForTracking: isForTracking,
        name: name,
        description: description,
        displayOrder: displayOrder,
        supportedTypes: supportedTypes,
      );
}

extension ListStatusesValueSettingDtoExtensions on List<SettingsStatusesValueDto> {
  List<SettingStatusesValue> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}
