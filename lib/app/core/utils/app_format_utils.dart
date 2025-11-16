import 'package:intl/intl.dart';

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
}