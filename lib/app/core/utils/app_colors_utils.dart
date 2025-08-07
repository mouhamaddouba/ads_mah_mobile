import 'package:flutter/material.dart';

abstract class AppColorsUtils {
  static Color shade(
    Color color,
    double factor,
  ) {
    return Color.lerp(
      color,
      Colors.black,
      factor,
    )!;
  }

  static Color tint(
    Color color,
    double factor,
  ) {
    return Color.lerp(
      color,
      Colors.white,
      factor,
    )!;
  }
}
