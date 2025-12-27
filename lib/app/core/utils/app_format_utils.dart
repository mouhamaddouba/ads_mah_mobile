import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../l10n/providers/app_localizations_provider.dart';

final class AppFormatUtils {
  const AppFormatUtils._();

  static String formatPrice({
    required num price,
  }) {
    final formatter = NumberFormat(
      '#,###.##',
    );
    return formatter.format(
      price,
    );
  }

  static String timeAgo({
    required WidgetRef ref,
    required DateTime dateTime,
    DateTime? now,
  }) {
    int ceilDiv(
      int value,
      int divisor,
    ) {
      return (value / divisor).ceil();
    }

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final reference = now ?? DateTime.now();
    final diffSeconds = reference
        .difference(
          dateTime,
        )
        .inSeconds
        .abs();

    // Seconds
    if (diffSeconds < 60) {
      final v = diffSeconds == 0 ? 1 : diffSeconds;
      if (v == 1) return localizations.secondSingular;
      if (v == 2) return localizations.secondsTwoPlural;
      if (v <= 10) return '$v ${localizations.secondsArabicFixPlural}';
      return '$v ${localizations.secondsPlural}';
    }

    // Minutes
    final minutes = ceilDiv(
      diffSeconds,
      60,
    );
    if (minutes < 60) {
      final v = minutes;
      if (v == 1) return localizations.minuteSingular;
      if (v == 2) return localizations.minutesTwoPlural;
      if (v <= 10) return '$v ${localizations.minutesArabicFixPlural}';
      return '$v ${localizations.minutesPlural}';
    }

    // Hours
    final hours = ceilDiv(
      diffSeconds,
      3600,
    );
    if (hours < 24) {
      final v = hours;
      if (v == 1) return localizations.hourSingular;
      if (v == 2) return localizations.hoursTwoPlural;
      if (v <= 10) return '$v ${localizations.hoursArabicFixPlural}';
      return '$v ${localizations.hoursPlural}';
    }

    // Days
    final days = ceilDiv(
      diffSeconds,
      86400,
    );
    if (days < 30) {
      final v = days;
      if (v == 1) return localizations.daySingular;
      if (v == 2) return localizations.daysTwoPlural;
      if (v <= 10) return '$v ${localizations.daysArabicFixPlural}';
      return '$v ${localizations.daysPlural}';
    }

    // Months (approx)
    final months = ceilDiv(
      days,
      30,
    );
    if (months < 12) {
      final v = months;
      if (v == 1) return localizations.monthSingular;
      if (v == 2) return localizations.monthsTwoPlural;
      if (v <= 10) return '$v ${localizations.monthsArabicFixPlural}';
      return '$v ${localizations.monthsPlural}';
    }

    // Years
    final years = ceilDiv(
      days,
      365,
    );
    final v = years;
    if (v == 1) return localizations.yearSingular;
    if (v == 2) return localizations.yearsTwoPlural;
    if (v <= 10) return '$v ${localizations.yearsArabicFixPlural}';
    return '$v ${localizations.yearsPlural}';
  }
}