class WorkingHoursInfo {
  final String dayOfWeek;
  final String openTime;
  final String closeTime;

  WorkingHoursInfo({
    required this.dayOfWeek,
    required this.openTime,
    required this.closeTime,
  });

  WorkingHoursInfo.defaultObj()
      : this(
          dayOfWeek: '',
          openTime: '',
          closeTime: '',
        );

  factory WorkingHoursInfo.fromJson(
    Map<String, dynamic> json,
  ) =>
      WorkingHoursInfo(
        dayOfWeek: json['dayOfWeek'] ?? '',
        openTime: json['openTime'] ?? '',
        closeTime: json['closeTime'] ?? '',
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'dayOfWeek': dayOfWeek,
        'openTime': openTime,
        'closeTime': closeTime,
      };

  WorkingHoursInfo copyWith({
    String? dayOfWeek,
    String? openTime,
    String? closeTime,
  }) =>
      WorkingHoursInfo(
        dayOfWeek: dayOfWeek ?? this.dayOfWeek,
        openTime: openTime ?? this.openTime,
        closeTime: closeTime ?? this.closeTime,
      );
}
