class WorkingHoursInfoDto {
  final String dayOfWeek;
  final String openTime;
  final String closeTime;

  WorkingHoursInfoDto({
    required this.dayOfWeek,
    required this.openTime,
    required this.closeTime,
  });

  factory WorkingHoursInfoDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      WorkingHoursInfoDto(
        dayOfWeek: json['dayOfWeek'] ?? '',
        openTime: json['openTime'] ?? '',
        closeTime: json['closeTime'] ?? '',
      );

  Map<String, dynamic> toJson() => {
        'dayOfWeek': dayOfWeek,
        'openTime': openTime,
        'closeTime': closeTime,
      };
}
