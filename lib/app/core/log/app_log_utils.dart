import 'package:flutter/foundation.dart' show kDebugMode, debugPrint;
import 'package:logger/logger.dart';

import 'log_level.dart';

abstract class AppLogUtils {
  static final Logger _logger = Logger(
    filter: AppLogFilter(),
    printer: PrettyPrinter(
      stackTraceBeginIndex: 0,
      methodCount: 0,
      errorMethodCount: 20,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      printTime: false,
      excludeBox: const {},
      noBoxingByDefault: true,
      excludePaths: const [],
      levelColors: LogLevel.defaultLevelColors,
      levelEmojis: null,
    ),
    output: ConsoleOutput(),
    level: Level.all,
  );

  static void errorLog({
    dynamic exception,
    String message = '',
    String tag = '',
    StackTrace? stackTrace,
  }) {
    if (tag.isNotEmpty) {
      _logger.e(
        tag,
      );
    }

    _logger.e(
      message,
      error: exception,
      stackTrace: stackTrace,
    );
  }

  static void infoLog({
    required String message,
    String tag = '',
    DataLogTypeEnum dataLogType = DataLogTypeEnum.mDefault,
  }) {
    if (!kDebugMode) {
      return;
    }

    if (tag.isNotEmpty) {
      _logger.i(
        tag,
      );
    }

    _logger.i(
      message,
    );

    // FLog.info(
    //   text: message,
    //   dataLogType: dataLogType.name,
    //   className: _getClassName(),
    //   methodName: _getMethodName(),
    // );
  }

  static void debugLog({
    required String message,
    String tag = '',
    DataLogTypeEnum dataLogType = DataLogTypeEnum.mDefault,
  }) {
    if (!kDebugMode) {
      return;
    }

    if (tag.isNotEmpty) {
      _logger.d(
        tag,
      );
    }

    _logger.d(
      message,
    );

    // FLog.info(
    //   text: message,
    //   dataLogType: dataLogType.name,
    //   className: _getClassName(),
    //   methodName: _getMethodName(),
    // );
  }
}

class AppLogFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    return kDebugMode;
  }
}

class ConsoleOutput extends LogOutput {
  @override
  void output(OutputEvent event) {
    for (var line in event.lines) {
      debugPrint(
        line,
      );
    }
  }
}

enum DataLogTypeEnum {
  mDefault,
  device,
  location,
  notification,
  network,
  database,
  errors,
}
