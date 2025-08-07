class ContactTime {
  static const defaultTime = '12:00 AM';

  final String day;
  final String? from;
  final String? to;

  ContactTime({
    required this.day,
    required this.from,
    required this.to,
  });

  ContactTime.defaultObj()
      : this(
          day: '',
          from: defaultTime,
          to: defaultTime,
        );

  factory ContactTime.fromJson(
    Map<String, dynamic> json,
  ) =>
      ContactTime(
        day: json['day'],
        from: json['from'] ?? defaultTime,
        to: json['to'] ?? defaultTime,
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'day': day,
        'from': from,
        'to': to,
      };

  ContactTime copyWith({
    String? day,
    String? from,
    String? to,
  }) =>
      ContactTime(
        day: day ?? this.day,
        from: from ?? this.from,
        to: to ?? this.to,
      );
}
