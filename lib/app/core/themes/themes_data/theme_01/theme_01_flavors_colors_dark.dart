import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../utils/app_colors_utils.dart';

abstract class Theme01FlavorsColorsDark {
  ///region Tarboosh

  // Warm charcoal (the old value had a zero alpha channel)
  static const scaffoldBackgroundColor = Color(0xFF14130F);

  static const primaryTarboosh = Color(0xFF73CFA6);
  static const onPrimaryTarboosh = Color(0xFF0B2A1F);
  static final primaryContainerTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.2);
  static final onPrimaryContainerTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.8);
  static final primaryFixedTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.4);
  static final primaryFixedDimTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.6);
  static final onPrimaryFixedTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.7);
  static final onPrimaryFixedVariantTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.3);

  // static final secondaryTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.4);
  // static final secondaryTarboosh = Color(0xFFFFEEEE);
  static const secondaryTarboosh = Color(0xFF26241E);
  static final onSecondaryTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.9);
  static final secondaryContainerTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.6);
  static final onSecondaryContainerTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.8);
  static final secondaryFixedTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.7);
  static final secondaryFixedDimTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.8);
  static final onSecondaryFixedTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.7);
  static final onSecondaryFixedVariantTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.4);

  static const tertiaryTarboosh = Color(0xFFF2A65A);
  static const onTertiaryTarboosh = Color(0xFF3A2005);
  static final tertiaryContainerTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.7);
  static final onTertiaryContainerTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.8);
  static final tertiaryFixedTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.7);
  static final tertiaryFixedDimTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.8);
  static final onTertiaryFixedTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.8);
  static final onTertiaryFixedVariantTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.5);

  static const errorTarboosh = Color(0xFFC9322A);
  static const onErrorTarboosh = Color(0xFF601410);
  static const errorContainerTarboosh = Color(0xFF8C1D18);
  static const onErrorContainerTarboosh = Color(0xFFF9DEDC);

  static const surfaceTarboosh = Color(0xFF1E1C17);
  static const onSurfaceTarboosh = Color(0xFFF2EEE5);
  static final surfaceDimTarboosh = AppColorsUtils.shade(surfaceTarboosh, 0.2);
  static final surfaceBrightTarboosh = AppColorsUtils.tint(surfaceTarboosh, 0.2);
  static final surfaceContainerLowestTarboosh = AppColorsUtils.shade(surfaceTarboosh, 0.5);
  static final surfaceContainerLowTarboosh = AppColorsUtils.shade(surfaceTarboosh, 0.4);
  static final surfaceContainerTarboosh = AppColorsUtils.shade(surfaceTarboosh, 0.3);
  static final surfaceContainerHighTarboosh = AppColorsUtils.tint(surfaceTarboosh, 0.3);
  static final surfaceContainerHighestTarboosh = AppColorsUtils.tint(surfaceTarboosh, 0.5);

  static final onSurfaceVariantTarboosh = AppColorsUtils.shade(onSurfaceTarboosh, 0.2);
  static final outlineTarboosh = AppColorsUtils.shade(onSurfaceTarboosh, 0.4);
  static final outlineVariantTarboosh = AppColorsUtils.shade(onSurfaceTarboosh, 0.6);

  static const shadowTarboosh = Color(0xFF000000);
  static const scrimTarboosh = Color(0xFF000000);
  static final inverseSurfaceTarboosh = AppColorsUtils.tint(surfaceTarboosh, 0.9);
  static final onInverseSurfaceTarboosh = AppColorsUtils.shade(surfaceTarboosh, 0.9);
  static final inversePrimaryTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.7);
  static final surfaceTintTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.3);

  static const textPrimary = Color(0xFFF2EEE5);
  static final fillingSecondary = AppColors.fillingSecondary;

  ///endregion Tarboosh
}
