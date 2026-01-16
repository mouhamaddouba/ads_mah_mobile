import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show kDebugMode;

abstract class FirebaseCrashlyticsUtils {
  static Future<void> init() async {
    await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
      !kDebugMode,
    );
  }

  static Future<void> recordFlutterError({
    required FlutterErrorDetails errorDetails,
    bool isFatal = true,
  }) {
    return Future.value();
    return FirebaseCrashlytics.instance.recordFlutterError(
      errorDetails,
      fatal: isFatal,
    );
  }

  static Future<void> recordError({
    required Object error,
    required StackTrace stackTrace,
    bool isFatal = true,
  }) {
    return Future.value();
    return FirebaseCrashlytics.instance.recordError(
      error,
      stackTrace,
      fatal: isFatal,
    );
  }
}
