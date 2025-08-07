import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../values/app_dimensions.dart';

class AppUiUtils {
  static Size getSizeFor(
    GlobalKey key,
  ) {
    final renderObject = key.currentContext?.findRenderObject();

    if (renderObject == null) {
      return const Size(
        AppDimensions.zero,
        AppDimensions.zero,
      );
    }

    final renderBox = renderObject as RenderBox;

    return renderBox.size; // or _widgetKey.currentContext?.size
  }

  static Offset getOffsetFor(
    GlobalKey key,
  ) {
    final renderObject = key.currentContext?.findRenderObject();

    if (renderObject == null) {
      return const Offset(
        AppDimensions.zero,
        AppDimensions.zero,
      );
    }

    final renderBox = renderObject as RenderBox;

    return renderBox.localToGlobal(
      Offset.zero,
    );
  }

  static void hideKeyboard(
    BuildContext? context,
  ) {
    assert(context != null);

    FocusScope.of(
      context!,
    ).requestFocus(
      FocusNode(),
    );
  }

  static void unFocusAll(
    BuildContext? context,
  ) {
    if (context != null) {
      FocusScopeNode currentFocus = FocusScope.of(
        context,
      );

      if (!currentFocus.hasPrimaryFocus) {
        currentFocus.unfocus();
      }
    }
  }

  static Future<void> changeSystemUiOverlays({
    required bool isShown,
  }) async {
    await SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: isShown ? SystemUiOverlay.values : [],
    );
  }

  static Future<void> changeScreenOrientation({
    required bool isReset,
    bool isLandscape = false,
  }) async {
    if (isReset) {
      await SystemChrome.setPreferredOrientations(
        DeviceOrientation.values,
      );

      return;
    }

    if (isLandscape) {
      await SystemChrome.setPreferredOrientations(
        [
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ],
      );
    } else {
      await SystemChrome.setPreferredOrientations(
        [
          DeviceOrientation.portraitDown,
          DeviceOrientation.portraitUp,
        ],
      );
    }
  }
}
