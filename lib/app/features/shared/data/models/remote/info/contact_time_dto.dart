class ContactTimeDto {
  static const defaultTime = '12:00 AM';

  final String day;
  final String? from;
  final String? to;

  ContactTimeDto({
    required this.day,
    required this.from,
    required this.to,
  });

  factory ContactTimeDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      ContactTimeDto(
        day: json['day'],
        from: json['from'] ?? defaultTime,
        to: json['to'] ?? defaultTime,
      );

  Map<String, dynamic> toJson() => {
        'day': day,
        'from': from,
        'to': to,
      };
}
