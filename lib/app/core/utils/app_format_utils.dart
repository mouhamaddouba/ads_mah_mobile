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
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final reference = now ?? DateTime.now();
    final diff = reference.difference(
      dateTime,
    );

    if (diff.inSeconds < 60) {
      return '${diff.inSeconds + 1} ${localizations.seconds}';
    }

    if (diff.inMinutes < 60) {
      return '${diff.inMinutes + 1} ${localizations.minutes}';
    }

    if (diff.inHours < 24) {
      return '${diff.inHours + 1} ${localizations.hour}';
    }

    if (diff.inDays < 30) {
      return '${diff.inDays + 1} ${localizations.days}';
    }

    // if (diff.inDays < 30) {
    //   final weeks = diff.inDays ~/ 7;
    //   return '$weeks ${localizations.week}';
    // }

    if (diff.inDays < 365) {
      final months = diff.inDays ~/ 30;
      return '${months + 1} ${localizations.months}';
    }

    final years = diff.inDays ~/ 365;
    return '${years + 1} ${localizations.years}';
  }
}