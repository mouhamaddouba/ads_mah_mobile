import 'package:flutter/material.dart';

import '../../../utils/app_colors_utils.dart';

abstract class Theme01FlavorsColorsDark {
  ///region Akar

  static const scaffoldBackgroundColor = Color(0xFF000000);

  static const primaryAkar = Color(0xFF1F4C6B);
  static const onPrimaryAkar = Color(0xFFFFFFFF);
  static final primaryContainerAkar = AppColorsUtils.shade(primaryAkar, 0.2);
  static final onPrimaryContainerAkar = AppColorsUtils.tint(primaryAkar, 0.8);
  static final primaryFixedAkar = AppColorsUtils.shade(primaryAkar, 0.4);
  static final primaryFixedDimAkar = AppColorsUtils.shade(primaryAkar, 0.6);
  static final onPrimaryFixedAkar = AppColorsUtils.tint(primaryAkar, 0.7);
  static final onPrimaryFixedVariantAkar = AppColorsUtils.shade(primaryAkar, 0.3);

  static final secondaryAkar = AppColorsUtils.shade(primaryAkar, 0.4);
  static final onSecondaryAkar = AppColorsUtils.tint(primaryAkar, 0.9);
  static final secondaryContainerAkar = AppColorsUtils.shade(primaryAkar, 0.6);
  static final onSecondaryContainerAkar = AppColorsUtils.tint(primaryAkar, 0.8);
  static final secondaryFixedAkar = AppColorsUtils.shade(primaryAkar, 0.7);
  static final secondaryFixedDimAkar = AppColorsUtils.shade(primaryAkar, 0.8);
  static final onSecondaryFixedAkar = AppColorsUtils.tint(primaryAkar, 0.7);
  static final onSecondaryFixedVariantAkar = AppColorsUtils.shade(primaryAkar, 0.4);

  static final tertiaryAkar = AppColorsUtils.shade(primaryAkar, 0.5);
  static final onTertiaryAkar = AppColorsUtils.tint(primaryAkar, 0.9);
  static final tertiaryContainerAkar = AppColorsUtils.shade(primaryAkar, 0.7);
  static final onTertiaryContainerAkar = AppColorsUtils.tint(primaryAkar, 0.8);
  static final tertiaryFixedAkar = AppColorsUtils.shade(primaryAkar, 0.7);
  static final tertiaryFixedDimAkar = AppColorsUtils.shade(primaryAkar, 0.8);
  static final onTertiaryFixedAkar = AppColorsUtils.tint(primaryAkar, 0.8);
  static final onTertiaryFixedVariantAkar = AppColorsUtils.shade(primaryAkar, 0.5);

  static const errorAkar = Color(0xFFF2B8B5);
  static const onErrorAkar = Color(0xFF601410);
  static const errorContainerAkar = Color(0xFF8C1D18);
  static const onErrorContainerAkar = Color(0xFFF9DEDC);

  static const surfaceAkar = Color(0xff181713);
  static const onSurfaceAkar = Color(0xFFE6E1E5);
  static final surfaceDimAkar = AppColorsUtils.shade(surfaceAkar, 0.2);
  static final surfaceBrightAkar = AppColorsUtils.tint(surfaceAkar, 0.2);
  static final surfaceContainerLowestAkar = AppColorsUtils.shade(surfaceAkar, 0.5);
  static final surfaceContainerLowAkar = AppColorsUtils.shade(surfaceAkar, 0.4);
  static final surfaceContainerAkar = AppColorsUtils.shade(surfaceAkar, 0.3);
  static final surfaceContainerHighAkar = AppColorsUtils.tint(surfaceAkar, 0.3);
  static final surfaceContainerHighestAkar = AppColorsUtils.tint(surfaceAkar, 0.5);

  static final onSurfaceVariantAkar = AppColorsUtils.shade(onSurfaceAkar, 0.2);
  static final outlineAkar = AppColorsUtils.shade(onSurfaceAkar, 0.4);
  static final outlineVariantAkar = AppColorsUtils.shade(onSurfaceAkar, 0.6);

  static const shadowAkar = Color(0xFF000000);
  static const scrimAkar = Color(0xFF000000);
  static final inverseSurfaceAkar = AppColorsUtils.tint(surfaceAkar, 0.9);
  static final onInverseSurfaceAkar = AppColorsUtils.shade(surfaceAkar, 0.9);
  static final inversePrimaryAkar = AppColorsUtils.shade(primaryAkar, 0.7);
  static final surfaceTintAkar = AppColorsUtils.shade(primaryAkar, 0.3);

  ///endregion Akar
}
