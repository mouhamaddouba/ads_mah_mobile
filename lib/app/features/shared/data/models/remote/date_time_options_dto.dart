class DateTimeOptionsDto {
  final int minutes;
  final int hours;
  final int days;
  final int months;
  final int years;

  DateTimeOptionsDto({
    required this.minutes,
    required this.hours,
    required this.days,
    required this.months,
    required this.years,
  });

  factory DateTimeOptionsDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      DateTimeOptionsDto(
        minutes: json['minutes'],
        hours: json['hours'],
        days: json['days'],
        months: json['months'],
        years: json['years'],
      );
}
