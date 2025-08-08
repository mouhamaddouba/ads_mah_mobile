import 'package:flutter/material.dart';

import '../../../utils/app_colors_utils.dart';

abstract class Theme01FlavorsColorsLight {
  ///region AdsMah

  static const scaffoldBackgroundColor = Color(0xfff7f7f7);

  static const primaryAdsMah = Color(0xFF3B7C4E);
  static const onPrimaryAdsMah = Color(0xFFFCFCFC);
  static final primaryContainerAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.2);
  static final onPrimaryContainerAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.8);
  static final primaryFixedAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.4);
  static final primaryFixedDimAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.6);
  static final onPrimaryFixedAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.7);
  static final onPrimaryFixedVariantAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.3);

  static const secondaryAdsMah = Color(0xFF3B7C4E);
  static final onSecondaryAdsMah = AppColorsUtils.shade(secondaryAdsMah, 0.9);
  static final secondaryContainerAdsMah = AppColorsUtils.tint(secondaryAdsMah, 0.6);
  static final onSecondaryContainerAdsMah = AppColorsUtils.shade(secondaryAdsMah, 0.8);
  static final secondaryFixedAdsMah = AppColorsUtils.tint(secondaryAdsMah, 0.7);
  static final secondaryFixedDimAdsMah = AppColorsUtils.tint(secondaryAdsMah, 0.8);
  static final onSecondaryFixedAdsMah = AppColorsUtils.shade(secondaryAdsMah, 0.7);
  static final onSecondaryFixedVariantAdsMah = AppColorsUtils.tint(secondaryAdsMah, 0.4);

  static final tertiaryAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.5);
  static final onTertiaryAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.9);
  static final tertiaryContainerAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.7);
  static final onTertiaryContainerAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.8);
  static final tertiaryFixedAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.7);
  static final tertiaryFixedDimAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.8);
  static final onTertiaryFixedAdsMah = AppColorsUtils.shade(primaryAdsMah, 0.8);
  static final onTertiaryFixedVariantAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.5);

  static const errorAdsMah = Color(0xFFF2B8B5);
  static const onErrorAdsMah = Color(0xFF601410);
  static const errorContainerAdsMah = Color(0xFF8C1D18);
  static const onErrorContainerAdsMah = Color(0xFFF9DEDC);

  static const surfaceAdsMah = Color(0xffffffff); // 0xfff8f8f8
  static const onSurfaceAdsMah = Color(0xFF121814);
  static final surfaceDimAdsMah = AppColorsUtils.tint(surfaceAdsMah, 0.2);
  static final surfaceBrightAdsMah = AppColorsUtils.shade(surfaceAdsMah, 0.2);
  static final surfaceContainerLowestAdsMah = AppColorsUtils.tint(surfaceAdsMah, 0.5);
  static final surfaceContainerLowAdsMah = AppColorsUtils.tint(surfaceAdsMah, 0.4);
  static final surfaceContainerAdsMah = AppColorsUtils.tint(surfaceAdsMah, 0.3);
  static final surfaceContainerHighAdsMah = AppColorsUtils.shade(surfaceAdsMah, 0.3);
  static final surfaceContainerHighestAdsMah = AppColorsUtils.shade(surfaceAdsMah, 0.5);

  static final onSurfaceVariantAdsMah = AppColorsUtils.tint(onSurfaceAdsMah, 0.2);
  static final outlineAdsMah = AppColorsUtils.tint(onSurfaceAdsMah, 0.4);
  static final outlineVariantAdsMah = AppColorsUtils.tint(onSurfaceAdsMah, 0.6);

  static const shadowAdsMah = Color(0xFF000000); // Black
  static const scrimAdsMah = Color(0xFF000000); // Black
  static final inverseSurfaceAdsMah = AppColorsUtils.shade(surfaceAdsMah, 0.9);
  static final onInverseSurfaceAdsMah = AppColorsUtils.tint(surfaceAdsMah, 0.9);
  static final inversePrimaryAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.7);
  static final surfaceTintAdsMah = AppColorsUtils.tint(primaryAdsMah, 0.3);

  ///endregion AdsMah
}
