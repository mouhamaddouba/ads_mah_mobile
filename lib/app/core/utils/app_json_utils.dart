/// Tolerant JSON readers.
///
/// The API is not consistent about scalar types (ids, ratings and prices arrive as int, double
/// or string, booleans as bool, 0/1 or '1'). A strict `as int?` cast threw a TypeError while
/// parsing a single item, which failed the whole list and left the screen empty.
abstract class AppJsonUtils {
  static int? asInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.round();
    return num.tryParse(value.toString().trim())?.round();
  }

  static double? asDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString().trim());
  }

  static bool? asBool(dynamic value) {
    if (value == null) return null;
    if (value is bool) return value;
    if (value is num) return value != 0;
    final text = value.toString().trim().toLowerCase();
    if (text == 'true' || text == '1') return true;
    if (text == 'false' || text == '0' || text.isEmpty) return false;
    return null;
  }

  static String? asString(dynamic value) {
    if (value == null) return null;
    if (value is String) return value;
    return value.toString();
  }

  /// `firstWhere` that returns null for unknown keys instead of throwing a StateError.
  static T? enumByKey<T>(
    Iterable<T> values,
    String Function(T value) keyOf,
    dynamic key,
  ) {
    final text = asString(key);
    if (text == null) return null;
    for (final value in values) {
      if (keyOf(value) == text) return value;
    }
    return null;
  }

  /// Media paths may be relative (server storage) or absolute (http, mock covers).
  static String? mediaUrl(
    dynamic path, {
    required String prefix,
  }) {
    final text = asString(path);
    if (text == null || text.isEmpty) return null;
    if (text.startsWith('http') || text.startsWith('mock-cover:') || text.startsWith('asset')) return text;
    return '$prefix$text';
  }
}
