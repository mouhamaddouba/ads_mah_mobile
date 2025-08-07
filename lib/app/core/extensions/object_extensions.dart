import 'package:flutter/foundation.dart' show kDebugMode;

import '../log/app_log_utils.dart';

extension ObjectExtensions on Object {
  void log({
    String tag = '',
  }) {
    if (kDebugMode) {
      AppLogUtils.debugLog(
        message: toString(),
        tag: tag,
      );
    }
  }
}
