import 'dart:ui';

import 'package:ads_mah_mobile/app/core/env/enums/flavor_enum.dart';
import 'package:ads_mah_mobile/app/core/env/env_configs.dart';

import 'theme_01_flavors_colors_dark.dart';

abstract class Theme01ColorsDark {
  static Color get primary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.primaryTarboosh;
    }

    return Theme01FlavorsColorsDark.primaryTarboosh;
  }

  static Color get onPrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.onPrimaryTarboosh;
    }

    return Theme01FlavorsColorsDark.onPrimaryTarboosh;
  }

  static Color get primaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.primaryContainerTarboosh;
    }

    return Theme01FlavorsColorsDark.primaryContainerTarboosh;
  }

  static Color get onPrimaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.onPrimaryContainerTarboosh;
    }

    return Theme01FlavorsColorsDark.onPrimaryContainerTarboosh;
  }

  static Color get secondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.secondaryTarboosh;
    }

    return Theme01FlavorsColorsDark.secondaryTarboosh;
  }

  static Color get onSecondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.onSecondaryTarboosh;
    }

    return Theme01FlavorsColorsDark.onSecondaryTarboosh;
  }

  static Color get secondaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.secondaryContainerTarboosh;
    }

    return Theme01FlavorsColorsDark.secondaryContainerTarboosh;
  }

  static Color get onSecondaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.onSecondaryContainerTarboosh;
    }

    return Theme01FlavorsColorsDark.onSecondaryContainerTarboosh;
  }

  static Color get tertiary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.tertiaryTarboosh;
    }

    return Theme01FlavorsColorsDark.tertiaryTarboosh;
  }

  static Color get onTertiary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.onTertiaryTarboosh;
    }

    return Theme01FlavorsColorsDark.onTertiaryTarboosh;
  }

  static Color get tertiaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.tertiaryContainerTarboosh;
    }

    return Theme01FlavorsColorsDark.tertiaryContainerTarboosh;
  }

  static Color get onTertiaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.onTertiaryContainerTarboosh;
    }

    return Theme01FlavorsColorsDark.onTertiaryContainerTarboosh;
  }

  static Color get error {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.errorTarboosh;
    }

    return Theme01FlavorsColorsDark.errorTarboosh;
  }

  static Color get onError {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.onErrorTarboosh;
    }

    return Theme01FlavorsColorsDark.onErrorTarboosh;
  }

  static Color get errorContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.errorContainerTarboosh;
    }

    return Theme01FlavorsColorsDark.errorContainerTarboosh;
  }

  static Color get onErrorContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.onErrorContainerTarboosh;
    }

    return Theme01FlavorsColorsDark.onErrorContainerTarboosh;
  }

  static Color get surface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.surfaceTarboosh;
    }

    return Theme01FlavorsColorsDark.surfaceTarboosh;
  }

  static Color get onSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.onSurfaceTarboosh;
    }

    return Theme01FlavorsColorsDark.onSurfaceTarboosh;
  }

  static Color get surfaceDim {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.surfaceDimTarboosh;
    }

    return Theme01FlavorsColorsDark.surfaceDimTarboosh;
  }

  static Color get surfaceBright {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.surfaceBrightTarboosh;
    }

    return Theme01FlavorsColorsDark.surfaceBrightTarboosh;
  }

  static Color get surfaceContainerLowest {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.surfaceContainerLowestTarboosh;
    }

    return Theme01FlavorsColorsDark.surfaceContainerLowestTarboosh;
  }

  static Color get surfaceContainerLow {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.surfaceContainerLowTarboosh;
    }

    return Theme01FlavorsColorsDark.surfaceContainerLowTarboosh;
  }

  static Color get surfaceContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.surfaceContainerTarboosh;
    }

    return Theme01FlavorsColorsDark.surfaceContainerTarboosh;
  }

  static Color get surfaceContainerHigh {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.surfaceContainerHighTarboosh;
    }

    return Theme01FlavorsColorsDark.surfaceContainerHighTarboosh;
  }

  static Color get surfaceContainerHighest {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.surfaceContainerHighestTarboosh;
    }

    return Theme01FlavorsColorsDark.surfaceContainerHighestTarboosh;
  }

  static Color get onSurfaceVariant {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.onSurfaceVariantTarboosh;
    }

    return Theme01FlavorsColorsDark.onSurfaceVariantTarboosh;
  }

  static Color get outline {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.outlineTarboosh;
    }

    return Theme01FlavorsColorsDark.outlineTarboosh;
  }

  static Color get outlineVariant {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.outlineVariantTarboosh;
    }

    return Theme01FlavorsColorsDark.outlineVariantTarboosh;
  }

  static Color get shadow {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.shadowTarboosh;
    }

    return Theme01FlavorsColorsDark.shadowTarboosh;
  }

  static Color get scrim {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.scrimTarboosh;
    }

    return Theme01FlavorsColorsDark.scrimTarboosh;
  }

  static Color get inverseSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.inverseSurfaceTarboosh;
    }

    return Theme01FlavorsColorsDark.inverseSurfaceTarboosh;
  }

  static Color get onInverseSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.onInverseSurfaceTarboosh;
    }

    return Theme01FlavorsColorsDark.onInverseSurfaceTarboosh;
  }

  static Color get inversePrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.inversePrimaryTarboosh;
    }

    return Theme01FlavorsColorsDark.inversePrimaryTarboosh;
  }

  static Color get surfaceTint {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.surfaceTintTarboosh;
    }

    return Theme01FlavorsColorsDark.surfaceTintTarboosh;
  }

  static Color get textPrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.textPrimary;
    }

    return Theme01FlavorsColorsDark.textPrimary;
  }

  static Color get fillingSecondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return Theme01FlavorsColorsDark.fillingSecondary;
    }

    return Theme01FlavorsColorsDark.fillingSecondary;
  }
}