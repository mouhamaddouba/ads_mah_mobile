class SettingsSocialDto {
  final String platform;
  final String value;

  SettingsSocialDto({
    required this.platform,
    required this.value,
  });

  factory SettingsSocialDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      SettingsSocialDto(
        platform: json['platform'] ?? '',
        value: json['value'] ?? '',
      );
}
