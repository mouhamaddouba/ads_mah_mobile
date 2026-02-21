import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../utils/app_colors_utils.dart';

abstract class Theme01FlavorsColorsLight {
  ///region Tarboosh

  static const scaffoldBackgroundColor = Color(0xfff1f1f1);

  static const primaryTarboosh = Color(0xFF4CAF50);
  static const onPrimaryTarboosh = Color(0xFFFCFCFC);
  static final primaryContainerTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.2);
  static final onPrimaryContainerTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.8);
  static final primaryFixedTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.4);
  static final primaryFixedDimTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.6);
  static final onPrimaryFixedTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.7);
  static final onPrimaryFixedVariantTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.3);

  // static final secondaryTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.4);
  // static final secondaryTarboosh = Color(0xFFFFEEEE);
  static final secondaryTarboosh = AppColors.gray11;
  static final onSecondaryTarboosh = AppColorsUtils.shade(secondaryTarboosh, 0.9);
  static final secondaryContainerTarboosh = AppColorsUtils.tint(secondaryTarboosh, 0.6);
  static final onSecondaryContainerTarboosh = AppColorsUtils.shade(secondaryTarboosh, 0.8);
  static final secondaryFixedTarboosh = AppColorsUtils.tint(secondaryTarboosh, 0.7);
  static final secondaryFixedDimTarboosh = AppColorsUtils.tint(secondaryTarboosh, 0.8);
  static final onSecondaryFixedTarboosh = AppColorsUtils.shade(secondaryTarboosh, 0.7);
  static final onSecondaryFixedVariantTarboosh = AppColorsUtils.tint(secondaryTarboosh, 0.4);

  static final tertiaryTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.5);
  static final onTertiaryTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.9);
  static final tertiaryContainerTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.7);
  static final onTertiaryContainerTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.8);
  static final tertiaryFixedTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.7);
  static final tertiaryFixedDimTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.8);
  static final onTertiaryFixedTarboosh = AppColorsUtils.shade(primaryTarboosh, 0.8);
  static final onTertiaryFixedVariantTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.5);

  static const errorTarboosh = Color(0xFFC9322A);
  static const onErrorTarboosh = Color(0xFF601410);
  static const errorContainerTarboosh = Color(0xFF8C1D18);
  static const onErrorContainerTarboosh = Color(0xFFF9DEDC);

  static const surfaceTarboosh = Color(0xffffffff); // 0xfff8f8f8
  static const onSurfaceTarboosh = Color(0xFF121814);
  static final surfaceDimTarboosh = AppColorsUtils.tint(surfaceTarboosh, 0.2);
  static final surfaceBrightTarboosh = AppColorsUtils.shade(surfaceTarboosh, 0.2);
  static final surfaceContainerLowestTarboosh = AppColorsUtils.tint(surfaceTarboosh, 0.5);
  static final surfaceContainerLowTarboosh = AppColorsUtils.tint(surfaceTarboosh, 0.4);
  static final surfaceContainerTarboosh = AppColorsUtils.tint(surfaceTarboosh, 0.3);
  static final surfaceContainerHighTarboosh = AppColorsUtils.shade(surfaceTarboosh, 0.3);
  static final surfaceContainerHighestTarboosh = AppColorsUtils.shade(surfaceTarboosh, 0.5);

  static final onSurfaceVariantTarboosh = AppColorsUtils.tint(onSurfaceTarboosh, 0.2);
  static final outlineTarboosh = AppColorsUtils.tint(onSurfaceTarboosh, 0.4);
  static final outlineVariantTarboosh = AppColorsUtils.tint(onSurfaceTarboosh, 0.6);

  static const shadowTarboosh = Color(0xFF000000); // Black
  static const scrimTarboosh = Color(0xFF000000); // Black
  static final inverseSurfaceTarboosh = AppColorsUtils.shade(surfaceTarboosh, 0.9);
  static final onInverseSurfaceTarboosh = AppColorsUtils.tint(surfaceTarboosh, 0.9);
  static final inversePrimaryTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.7);
  static final surfaceTintTarboosh = AppColorsUtils.tint(primaryTarboosh, 0.3);

  static final textPrimary = Color(0xFF000000);
  static final fillingSecondary = AppColors.fillingSecondary;

  ///endregion Tarboosh
}
