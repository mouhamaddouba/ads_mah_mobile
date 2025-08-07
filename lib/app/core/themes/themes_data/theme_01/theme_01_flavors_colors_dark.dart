import 'package:flutter/material.dart';

import '../../../utils/app_colors_utils.dart';

abstract class Theme01FlavorsColorsDark {
  ///region AdsMah

  static const scaffoldBackgroundColor = Color(0xFF000000);

  static const primaryAdsMah = Color(0xFF3B7C4E);
  static const onPrimaryAdsMah = Color(0xFFFFFFFF);
  static final primaryContainerAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.2);
  static final onPrimaryContainerAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.8);
  static final primaryFixedAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.4);
  static final primaryFixedDimAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.6);
  static final onPrimaryFixedAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.7);
  static final onPrimaryFixedVariantAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.3);

  static final secondaryAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.4);
  static final onSecondaryAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.9);
  static final secondaryContainerAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.6);
  static final onSecondaryContainerAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.8);
  static final secondaryFixedAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.7);
  static final secondaryFixedDimAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.8);
  static final onSecondaryFixedAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.7);
  static final onSecondaryFixedVariantAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.4);

  static final tertiaryAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.5);
  static final onTertiaryAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.9);
  static final tertiaryContainerAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.7);
  static final onTertiaryContainerAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.8);
  static final tertiaryFixedAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.7);
  static final tertiaryFixedDimAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.8);
  static final onTertiaryFixedAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.8);
  static final onTertiaryFixedVariantAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.5);

  static const errorAdsMah = Color(0xFFF2B8B5);
  static const onErrorAdsMah = Color(0xFF601410);
  static const errorContainerAdsMah = Color(0xFF8C1D18);
  static const onErrorContainerAdsMah = Color(0xFFF9DEDC);

  static const surfaceAdsMah = Color(0xff181713);
  static const onSurfaceAdsMah = Color(0xFFE6E1E5);
  static final surfaceDimAdsMah = AppColorsUtils.shade(surfaceAdsMah, 0.2);
  static final surfaceBrightAdsMah = AppColorsUtils.tint(surfaceAdsMah, 0.2);
  static final surfaceContainerLowestAdsMah = AppColorsUtils.shade(surfaceAdsMah, 0.5);
  static final surfaceContainerLowAdsMah = AppColorsUtils.shade(surfaceAdsMah, 0.4);
  static final surfaceContainerAdsMah = AppColorsUtils.shade(surfaceAdsMah, 0.3);
  static final surfaceContainerHighAdsMah = AppColorsUtils.tint(surfaceAdsMah, 0.3);
  static final surfaceContainerHighestAdsMah = AppColorsUtils.tint(surfaceAdsMah, 0.5);

  static final onSurfaceVariantAdsMah = AppColorsUtils.shade(onSurfaceAdsMah, 0.2);
  static final outlineAdsMah = AppColorsUtils.shade(onSurfaceAdsMah, 0.4);
  static final outlineVariantAdsMah = AppColorsUtils.shade(onSurfaceAdsMah, 0.6);

  static const shadowAdsMah = Color(0xFF000000);
  static const scrimAdsMah = Color(0xFF000000);
  static final inverseSurfaceAdsMah = AppColorsUtils.tint(surfaceAdsMah, 0.9);
  static final onInverseSurfaceAdsMah = AppColorsUtils.shade(surfaceAdsMah, 0.9);
  static final inversePrimaryAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.7);
  static final surfaceTintAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.3);

  ///endregion AdsMah
}
