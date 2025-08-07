import 'setting_statuses_value.dart';

class SettingStatuses {
  final List<String> types;
  final List<SettingStatusesValue> values;

  SettingStatuses({
    required this.types,
    required this.values,
  });

  List<SettingStatusesValue> get forAdminStatuses => values
      .where(
        (element) => element.isForAdmin == true,
      )
      .toList();

  List<SettingStatusesValue> get finishStatuses => values
      .where(
        (element) => element.isForFinish == true,
      )
      .toList();

  List<SettingStatusesValue> get deliveryBoyStatuses => values
      .where(
        (element) => element.isForDeliveryBoy == true,
      )
      .toList();

  List<SettingStatusesValue> get vendorStatuses => values
      .where(
        (element) => element.isForVendor == true,
      )
      .toList();

  List<SettingStatusesValue> get forDeliveryBoyFilters => values
      .where(
        (element) => element.isForDeliveryBoyFilters == true,
      )
      .toList();

  List<SettingStatusesValue> get forVendorFilters => values
      .where(
        (element) => element.isForVendorFilters == true,
      )
      .toList();

  List<SettingStatusesValue> get forClientFilters => values
      .where(
        (element) => element.isForClientFilters == true,
      )
      .toList();

  List<SettingStatusesValue> get canDeleteStatuses => values
      .where(
        (element) => element.canDelete == true,
      )
      .toList();

  List<SettingStatusesValue> get forTrackingStatuses => values
      .where(
        (element) => element.isForTracking == true,
      )
      .toList();

  factory SettingStatuses.defaultObj() => SettingStatuses(
        types: [],
        values: [],
      );

  factory SettingStatuses.fromJson(
    Map<String, dynamic> json,
  ) {
    var typesList = json['types']?.cast<String>() ?? [];
    var valuesList = (json['values'] as List)
        .map(
          (element) => SettingStatusesValue.fromJson(
            element,
          ),
        )
        .toList();

    return SettingStatuses(
      types: typesList,
      values: valuesList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'types': types,
      'values': values
          .map(
            (element) => element.toJson(),
          )
          .toList(),
    };
  }
}
