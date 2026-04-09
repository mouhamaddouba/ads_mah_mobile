import 'package:ads_mah_mobile/app/core/values/constants/enums/app_country_code_enum.dart';
import 'package:flutter/material.dart' as material;
import 'package:intl/intl.dart';
import 'package:jiffy/jiffy.dart';

import '../log/app_log_utils.dart';
import '../values/constants/app_urls.dart';
import '../values/constants/enums/date_time_type_enum.dart';

extension StringExtension on String {
  // TODO: Implement it for translation
  String get tr => this;

  String get toPath => '/$this';

  // Te search for every string not localized
  String get hardcoded => this;

  bool get hasOnlyWhitespaces => trim().isEmpty && isNotEmpty;

  String get countryCode {
    for (final countryCode in AppCountryCodeEnum.values) {
      final condition = startsWith(
        countryCode.code,
      );

      if (condition) {
        return countryCode.code;
      }
    }

    return '';
  }

  String toSpaceSeparated() {
    final value = replaceAllMapped(
      RegExp(r'.{4}'),
      (match) => '${match.group(0)} ',
    );

    return value;
  }

  String removeWhitespace() {
    // This pattern means "at least one space, or more"
    // \\s : space
    // +   : one or more
    return replaceAll(
      RegExp('\\s+'),
      '',
    );
  }

  String toDate({
    DateTimeTypeEnum formatType = DateTimeTypeEnum.dateTimeFormat06,
    bool isUtc = true,
  }) {
    try {
      if (isEmpty) {
        return this;
      }

      final dateTime = Jiffy.parse(
        this,
        isUtc: isUtc,
      );

      return dateTime.toLocal().format(
            pattern: formatType.format,
          );
    } catch (ex) {
      AppLogUtils.errorLog(
        message: 'toDate extension',
        exception: ex,
      );
    }

    return this;
  }

  String get dayName {
    DateFormat dateFormat = DateFormat(
      DateTimeTypeEnum.dateFormat06.format,
    );
    DateTime dateTime = dateFormat.parse(
      this,
    );
    return DateFormat.EEEE().format(
      dateTime,
    );
  }

  material.Color get hexToColor => material.Color(
        int.parse(
          replaceFirst(
            '#',
            '',
          ),
          radix: 16,
        ),
      );

  bool get isArabic {
    for (var char in runes) {
      if (char >= 0x0600 && char <= 0x06FF) {
        return true;
      }
    }

    return false;
  }

  material.TextDirection get textDirection => isArabic ? material.TextDirection.rtl : material.TextDirection.ltr;

  String addCommaSpace() {
    final comma = isArabic ? '، ' : ', ';
    return '$this$comma';
  }

  String take({
    required int number,
  }) {
    return number > length
        ? this
        : substring(
            0,
            number,
          );
  }

  String exceptLastChars({
    required int number,
  }) {
    return length < number
        ? ''
        : substring(
            0,
            length - number,
          );
  }

  String get toServerUrl => '${AppUrls.serverUrl}/storage/$this';

  String toChatImageUrl({
    required int messageId,
  }) {
    if (isEmpty || contains('http') || startsWith('asset') || startsWith('/') || endsWith('.svg')) {
      return this;
    }

    return '${AppUrls.apiUrl}user/message/$messageId/$this';
  }

  String get cleanErrorMessage {
    return replaceAll(RegExp(r'^(DioException|Exception)(\s*\[.*?\])?:\s*'), '').trim();
  }
}

extension StringNullableExtension on String? {
  DateTime? get parseToDateTime {
    try {
      if (this != null) {
        final dataTime = Jiffy.parse(
          this!,
          isUtc: true,
        ).dateTime;

        return dataTime;
      }
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        exception: exception,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  bool get isNullOrEmpty => this == null || this?.isEmpty == true;

  bool get isNotNullOrEmpty => !isNullOrEmpty;

  bool get isEmptyOrZero => this?.isEmpty == true || this == '0,0' || this == '0';

  bool get isNotEmptyOrZero => !isEmptyOrZero;

  DateTime? get timeStringToDateTime {
    try {
      final now = DateTime.now();

      return Jiffy.parse(
        '${now.year}-${now.month}-${now.day} $this',
        pattern: 'yyyy-MM-dd HH:mm a',
      ).dateTime;
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        exception: exception,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

// DateTime get timeStringToDateTime {
//   final now = DateTime.now();
//
//   return Jiffy.parse(
//     '${now.year}-${now.month.toString().padLeft(
//           2,
//           '0',
//         )}-${now.day.toString().padLeft(
//           2,
//           '0',
//         )} $this',
//     pattern: 'yyyy-MM-dd hh:mm a',
//   ).dateTime;
// }
}
