// ignore_for_file: constant_identifier_names

import 'package:logger/logger.dart';

enum LogLevel {
  all(
    priority: 0,
  ),
  trace(
    priority: 1000,
  ),
  debug(
    priority: 2000,
  ),
  info(
    priority: 3000,
  ),
  warning(
    priority: 4000,
  ),
  error(
    priority: 5000,
  ),
  fatal(
    priority: 6000,
  ),
  custom(
    priority: 7000,
  ),
  off(
    priority: 10000,
  ),
  ;

  final int priority;

  const LogLevel({
    required this.priority,
  });

  int toDartLogLevelPriority() {
    switch (this) {
      case LogLevel.all:
        return 0;
      case LogLevel.trace:
        return 1000;
      case LogLevel.debug:
        return 2000;
      case LogLevel.info:
        return 3000;
      case LogLevel.warning:
        return 4000;
      case LogLevel.error:
        return 5000;
      case LogLevel.fatal:
        return 6000;
      case LogLevel.custom:
        return 7000;
      case LogLevel.off:
        return 10000;
    }
  }

  Level toLoggerLevel() {
    switch (this) {
      case LogLevel.all:
        return Level.all;
      case LogLevel.trace:
        return Level.trace;
      case LogLevel.debug:
        return Level.debug;
      case LogLevel.info:
        return Level.info;
      case LogLevel.warning:
        return Level.warning;
      case LogLevel.error:
        return Level.error;
      case LogLevel.custom:
      case LogLevel.fatal:
        return Level.fatal;
      case LogLevel.off:
        return Level.off;
    }
  }

  static final Map<Level, AnsiColor> defaultLevelColors = {
    Level.trace: const AnsiColor.none(),
    Level.debug: AnsiColor.fg(
      AnsiColor.grey(
        0.5,
      ),
    ),
    Level.info: const AnsiColor.fg(
      12,
    ),
    Level.warning: const AnsiColor.fg(
      208,
    ),
    Level.error: const AnsiColor.fg(
      196,
    ),
    Level.fatal: const AnsiColor.fg(
      199,
    ),
  };
}
