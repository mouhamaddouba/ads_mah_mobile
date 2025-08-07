import 'package:flutter/material.dart';

import '../values/constants/app_constants.dart';

extension ColorsExtension on Color {
  String colorToHex() {
    return '#${value.toRadixString(16).padLeft(8, '0')}';
  }

  Color get suitableForeground {
    final brightness = computeLuminance();
    return brightness > 0.5 ? Colors.black : Colors.white;
  }

  Color applyOpacity({
    double value = AppConstants.opacity_02,
  }) =>
      withOpacity(
        value,
      );
}
