import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  DateTime get nextMonth => DateTime(year, month + 1, 1);

  DateTime get previousMonth => DateTime(year, month - 1, 1);

  bool get isBeforeLastMonthDay {
    DateTime lastDayOfMonth = DateTime(year, month + 1, 0);
    return lastDayOfMonth.difference(this).inDays == 1;
  }

  List<DateTime> get monthDays {
    DateTime firstDayOfMonth = DateTime(year, month, 1);
    DateTime lastDayOfMonth = DateTime(year, month + 1, 0);

    final daysCount = lastDayOfMonth.difference(firstDayOfMonth).inDays + 1;

    return List.generate(
      daysCount,
      (int index) {
        return firstDayOfMonth.add(
          Duration(
            days: index,
          ),
        );
      },
    );
  }

  TimeOfDay toTimeOfDay() {
    return TimeOfDay(
      hour: hour,
      minute: minute,
    );
  }

  bool isBeforeOrEqualDate(
    DateTime other,
  ) {
    final firstDate = toUtc();
    final secondDate = other.toUtc();
    return firstDate.year <= secondDate.year && firstDate.month <= secondDate.month && firstDate.day <= secondDate.day;
  }

  bool isBeforeDate(
    DateTime other,
  ) {
    final firstDate = toUtc();
    final secondDate = other.toUtc();
    return firstDate.year < secondDate.year && firstDate.month < secondDate.month && firstDate.day < secondDate.day;
  }

  bool isBeforeMonth(
    DateTime other,
  ) {
    final firstDate = toUtc();
    final secondDate = other.toUtc();
    return firstDate.year <= secondDate.year && firstDate.month < secondDate.month;
  }

  bool isAfterOrEqualDate(
    DateTime other,
  ) {
    final firstDate = toUtc();
    final secondDate = other.toUtc();
    return firstDate.year >= secondDate.year && firstDate.month >= secondDate.month && firstDate.day >= secondDate.day;
  }

  bool isAfterDate(
    DateTime other,
  ) {
    final firstDate = toUtc();
    final secondDate = other.toUtc();
    return firstDate.year > secondDate.year && firstDate.month > secondDate.month && firstDate.day > secondDate.day;
  }

  bool isAfterMonth(
    DateTime other,
  ) {
    final firstDate = toUtc();
    final secondDate = other.toUtc();
    return firstDate.year >= secondDate.year && firstDate.month > secondDate.month;
  }

  bool isEqual(DateTime other) => compareTo(other) == 0;

  bool isNotEqual(DateTime other) => compareTo(other) != 0;

  String formattedTime() {
    int hour = this.hour;
    int minute = this.minute;

    // Determine AM or PM
    String amPm = hour < 12 ? 'AM' : 'PM';

    // Convert to 12-hour format
    hour = hour % 12;
    if (hour == 0) {
      hour = 12; // 0 should be displayed as 12 AM
    }

    return '$amPm $hour:$minute';
  }
}
