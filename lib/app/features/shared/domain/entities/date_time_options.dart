class DateTimeOptions {
  final int minutes;
  final int hours;
  final int days;
  final int months;
  final int years;

  DateTimeOptions({
    required this.minutes,
    required this.hours,
    required this.days,
    required this.months,
    required this.years,
  });

  factory DateTimeOptions.defaultObj() => DateTimeOptions(
        minutes: 0,
        hours: 0,
        days: 0,
        months: 0,
        years: 0,
      );
}
