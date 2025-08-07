import 'dart:io';

import 'package:flutter/foundation.dart';

abstract class AppPlatformUtils {
  static bool get isPlatformWindows => !kIsWeb && Platform.isWindows;

  static bool get isPlatformMacOS => !kIsWeb && Platform.isMacOS;

  static bool get isPlatformLinux => !kIsWeb && Platform.isLinux;

  static bool get isDesktop => !kIsWeb && (Platform.isWindows || Platform.isMacOS || Platform.isLinux);

  static bool get isPlatformAndroid => Platform.isAndroid;

  static bool get isPlatformIOS => !kIsWeb && Platform.isIOS;

  static bool get isPlatformFuchsia => !kIsWeb && Platform.isFuchsia;

  static bool get isMobile => Platform.isAndroid || Platform.isIOS || Platform.isFuchsia;

  static bool get isPlatformWebBrowser => kIsWeb;

  static String get currentPlatform {
    if (Platform.isWindows) {
      return 'Windows';
    }

    if (Platform.isMacOS) {
      return 'macOS';
    }

    if (Platform.isLinux) {
      return 'Linux';
    }

    if (Platform.isAndroid) {
      return 'Android';
    }

    if (Platform.isIOS) {
      return 'iOS';
    }

    if (Platform.isFuchsia) {
      return 'Fuchsia';
    }

    if (kIsWeb) {
      return 'Web';
    }

    return 'Unknown';
  }
}
