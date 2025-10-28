import 'dart:ui';

import 'package:ads_mah_mobile/app/core/env/enums/flavor_enum.dart';
import 'package:ads_mah_mobile/app/core/env/env_configs.dart';
import 'package:ads_mah_mobile/app/core/themes/themes_data/theme_01/theme_01_flavors_colors_light.dart';

abstract class Theme01ColorsLight {
  static Color get primary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.primaryTarboosh;
    }

    return Theme01FlavorsColorsLight.primaryTarboosh;
  }

  static Color get onPrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.onPrimaryTarboosh;
    }

    return Theme01FlavorsColorsLight.onPrimaryTarboosh;
  }

  static Color get primaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.primaryContainerTarboosh;
    }

    return Theme01FlavorsColorsLight.primaryContainerTarboosh;
  }

  static Color get onPrimaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.onPrimaryContainerTarboosh;
    }

    return Theme01FlavorsColorsLight.onPrimaryContainerTarboosh;
  }

  static Color get secondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.secondaryTarboosh;
    }

    return Theme01FlavorsColorsLight.secondaryTarboosh;
  }

  static Color get onSecondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.onSecondaryTarboosh;
    }

    return Theme01FlavorsColorsLight.onSecondaryTarboosh;
  }

  static Color get secondaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.secondaryContainerTarboosh;
    }

    return Theme01FlavorsColorsLight.secondaryContainerTarboosh;
  }

  static Color get onSecondaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.onSecondaryContainerTarboosh;
    }

    return Theme01FlavorsColorsLight.onSecondaryContainerTarboosh;
  }

  static Color get tertiary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.tertiaryTarboosh;
    }

    return Theme01FlavorsColorsLight.tertiaryTarboosh;
  }

  static Color get onTertiary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.onTertiaryTarboosh;
    }

    return Theme01FlavorsColorsLight.onTertiaryTarboosh;
  }

  static Color get tertiaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.tertiaryContainerTarboosh;
    }

    return Theme01FlavorsColorsLight.tertiaryContainerTarboosh;
  }

  static Color get onTertiaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.onTertiaryContainerTarboosh;
    }

    return Theme01FlavorsColorsLight.onTertiaryContainerTarboosh;
  }

  static Color get error {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.errorTarboosh;
    }

    return Theme01FlavorsColorsLight.errorTarboosh;
  }

  static Color get onError {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.onErrorTarboosh;
    }

    return Theme01FlavorsColorsLight.onErrorTarboosh;
  }

  static Color get errorContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.errorContainerTarboosh;
    }

    return Theme01FlavorsColorsLight.errorContainerTarboosh;
  }

  static Color get onErrorContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.onErrorContainerTarboosh;
    }

    return Theme01FlavorsColorsLight.onErrorContainerTarboosh;
  }

  static Color get surface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.surfaceTarboosh;
    }

    return Theme01FlavorsColorsLight.surfaceTarboosh;
  }

  static Color get onSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.onSurfaceTarboosh;
    }

    return Theme01FlavorsColorsLight.onSurfaceTarboosh;
  }

  static Color get surfaceDim {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.surfaceDimTarboosh;
    }

    return Theme01FlavorsColorsLight.surfaceDimTarboosh;
  }

  static Color get surfaceBright {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.surfaceBrightTarboosh;
    }

    return Theme01FlavorsColorsLight.surfaceBrightTarboosh;
  }

  static Color get surfaceContainerLowest {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.surfaceContainerLowestTarboosh;
    }

    return Theme01FlavorsColorsLight.surfaceContainerLowestTarboosh;
  }

  static Color get surfaceContainerLow {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.surfaceContainerLowTarboosh;
    }

    return Theme01FlavorsColorsLight.surfaceContainerLowTarboosh;
  }

  static Color get surfaceContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.surfaceContainerTarboosh;
    }

    return Theme01FlavorsColorsLight.surfaceContainerTarboosh;
  }

  static Color get surfaceContainerHigh {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.surfaceContainerHighTarboosh;
    }

    return Theme01FlavorsColorsLight.surfaceContainerHighTarboosh;
  }

  static Color get surfaceContainerHighest {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.surfaceContainerHighestTarboosh;
    }

    return Theme01FlavorsColorsLight.surfaceContainerHighestTarboosh;
  }

  static Color get onSurfaceVariant {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.onSurfaceVariantTarboosh;
    }

    return Theme01FlavorsColorsLight.onSurfaceVariantTarboosh;
  }

  static Color get outline {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.outlineTarboosh;
    }

    return Theme01FlavorsColorsLight.outlineTarboosh;
  }

  static Color get outlineVariant {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.outlineVariantTarboosh;
    }

    return Theme01FlavorsColorsLight.outlineVariantTarboosh;
  }

  static Color get shadow {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.shadowTarboosh;
    }

    return Theme01FlavorsColorsLight.shadowTarboosh;
  }

  static Color get scrim {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.scrimTarboosh;
    }

    return Theme01FlavorsColorsLight.scrimTarboosh;
  }

  static Color get inverseSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.inverseSurfaceTarboosh;
    }

    return Theme01FlavorsColorsLight.inverseSurfaceTarboosh;
  }

  static Color get onInverseSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.onInverseSurfaceTarboosh;
    }

    return Theme01FlavorsColorsLight.onInverseSurfaceTarboosh;
  }

  static Color get inversePrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.inversePrimaryTarboosh;
    }

    return Theme01FlavorsColorsLight.inversePrimaryTarboosh;
  }

  static Color get surfaceTint {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.surfaceTintTarboosh;
    }

    return Theme01FlavorsColorsLight.surfaceTintTarboosh;
  }

  static Color get textPrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.textPrimary;
    }

    return Theme01FlavorsColorsLight.textPrimary;
  }

  static Color get fillingSecondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsLight.fillingSecondary;
    }

    return Theme01FlavorsColorsLight.fillingSecondary;
  }
}