class Device {
  final int id;
  final String name;
  final String time;
  final bool isCurrentDevice;

  const Device({
    required this.id,
    required this.name,
    required this.time,
    this.isCurrentDevice = false,
  });

  factory Device.fromJson(
    Map<String, dynamic> json,
  ) =>
      Device(
        id: json['id'] as int,
        name: json['sessionTitle'],
        time: json['additionalInfo'],
        isCurrentDevice: json['isCurrent'] as int == 1,
      );
}