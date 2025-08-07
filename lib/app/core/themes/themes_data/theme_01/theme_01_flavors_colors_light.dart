import 'package:flutter/material.dart';

import '../../../utils/app_colors_utils.dart';

abstract class Theme01FlavorsColorsLight {
  ///region Akar

  static const scaffoldBackgroundColor = Color(0xfff7f7f7);

  static const primaryAkar = Color(0xFF1F4C6B);
  static const onPrimaryAkar = Color(0xFFFCFCFC);
  static final primaryContainerAkar = AppColorsUtils.tint(primaryAkar, 0.2);
  static final onPrimaryContainerAkar = AppColorsUtils.shade(primaryAkar, 0.8);
  static final primaryFixedAkar = AppColorsUtils.tint(primaryAkar, 0.4);
  static final primaryFixedDimAkar = AppColorsUtils.tint(primaryAkar, 0.6);
  static final onPrimaryFixedAkar = AppColorsUtils.shade(primaryAkar, 0.7);
  static final onPrimaryFixedVariantAkar = AppColorsUtils.tint(primaryAkar, 0.3);

  static const secondaryAkar = Color(0xFF474342);
  static final onSecondaryAkar = AppColorsUtils.shade(secondaryAkar, 0.9);
  static final secondaryContainerAkar = AppColorsUtils.tint(secondaryAkar, 0.6);
  static final onSecondaryContainerAkar = AppColorsUtils.shade(secondaryAkar, 0.8);
  static final secondaryFixedAkar = AppColorsUtils.tint(secondaryAkar, 0.7);
  static final secondaryFixedDimAkar = AppColorsUtils.tint(secondaryAkar, 0.8);
  static final onSecondaryFixedAkar = AppColorsUtils.shade(secondaryAkar, 0.7);
  static final onSecondaryFixedVariantAkar = AppColorsUtils.tint(secondaryAkar, 0.4);

  static final tertiaryAkar = AppColorsUtils.tint(primaryAkar, 0.5);
  static final onTertiaryAkar = AppColorsUtils.shade(primaryAkar, 0.9);
  static final tertiaryContainerAkar = AppColorsUtils.tint(primaryAkar, 0.7);
  static final onTertiaryContainerAkar = AppColorsUtils.shade(primaryAkar, 0.8);
  static final tertiaryFixedAkar = AppColorsUtils.tint(primaryAkar, 0.7);
  static final tertiaryFixedDimAkar = AppColorsUtils.tint(primaryAkar, 0.8);
  static final onTertiaryFixedAkar = AppColorsUtils.shade(primaryAkar, 0.8);
  static final onTertiaryFixedVariantAkar = AppColorsUtils.tint(primaryAkar, 0.5);

  static const errorAkar = Color(0xFFF2B8B5);
  static const onErrorAkar = Color(0xFF601410);
  static const errorContainerAkar = Color(0xFF8C1D18);
  static const onErrorContainerAkar = Color(0xFFF9DEDC);

  static const surfaceAkar = Color(0xffffffff); // 0xfff8f8f8
  static const onSurfaceAkar = Color(0xFF121814);
  static final surfaceDimAkar = AppColorsUtils.tint(surfaceAkar, 0.2);
  static final surfaceBrightAkar = AppColorsUtils.shade(surfaceAkar, 0.2);
  static final surfaceContainerLowestAkar = AppColorsUtils.tint(surfaceAkar, 0.5);
  static final surfaceContainerLowAkar = AppColorsUtils.tint(surfaceAkar, 0.4);
  static final surfaceContainerAkar = AppColorsUtils.tint(surfaceAkar, 0.3);
  static final surfaceContainerHighAkar = AppColorsUtils.shade(surfaceAkar, 0.3);
  static final surfaceContainerHighestAkar = AppColorsUtils.shade(surfaceAkar, 0.5);

  static final onSurfaceVariantAkar = AppColorsUtils.tint(onSurfaceAkar, 0.2);
  static final outlineAkar = AppColorsUtils.tint(onSurfaceAkar, 0.4);
  static final outlineVariantAkar = AppColorsUtils.tint(onSurfaceAkar, 0.6);

  static const shadowAkar = Color(0xFF000000); // Black
  static const scrimAkar = Color(0xFF000000); // Black
  static final inverseSurfaceAkar = AppColorsUtils.shade(surfaceAkar, 0.9);
  static final onInverseSurfaceAkar = AppColorsUtils.tint(surfaceAkar, 0.9);
  static final inversePrimaryAkar = AppColorsUtils.tint(primaryAkar, 0.7);
  static final surfaceTintAkar = AppColorsUtils.tint(primaryAkar, 0.3);

  ///endregion Akar
}
