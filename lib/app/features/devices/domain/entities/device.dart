import '../../core/values/enums/device_type_enum.dart';

class Device {
  final int id;
  final String name;
  final DeviceTypeEnum deviceType;
  final String time;
  final bool isCurrentDevice;

  const Device({
    required this.id,
    required this.name,
    required this.deviceType,
    required this.time,
    this.isCurrentDevice = false,
  });

  factory Device.fromJson(
    Map<String, dynamic> json,
  ) =>
      Device(
        id: json['id'] as int,
        name: json['sessionTitle'],
        deviceType: json['deviceType'] == null ? DeviceTypeEnum.mobile : DeviceTypeEnum.desktop,
        time: json['additionalInfo'],
        isCurrentDevice: json['isCurrent'] as int == 1,
      );
}