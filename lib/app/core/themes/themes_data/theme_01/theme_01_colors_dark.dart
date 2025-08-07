import 'dart:ui';

import 'package:ads_mah_mobile/app/core/env/enums/flavor_enum.dart';
import 'package:ads_mah_mobile/app/core/env/env_configs.dart';

import 'theme_01_flavors_colors_dark.dart';

abstract class Theme01ColorsDark {
  static Color get primary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.primaryAdsMah;
    }

    return Theme01FlavorsColorsDark.primaryAdsMah;
  }

  static Color get onPrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.onPrimaryAdsMah;
    }

    return Theme01FlavorsColorsDark.onPrimaryAdsMah;
  }

  static Color get primaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.primaryContainerAdsMah;
    }

    return Theme01FlavorsColorsDark.primaryContainerAdsMah;
  }

  static Color get onPrimaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.onPrimaryContainerAdsMah;
    }

    return Theme01FlavorsColorsDark.onPrimaryContainerAdsMah;
  }

  static Color get secondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.secondaryAdsMah;
    }

    return Theme01FlavorsColorsDark.secondaryAdsMah;
  }

  static Color get onSecondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.onSecondaryAdsMah;
    }

    return Theme01FlavorsColorsDark.onSecondaryAdsMah;
  }

  static Color get secondaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.secondaryContainerAdsMah;
    }

    return Theme01FlavorsColorsDark.secondaryContainerAdsMah;
  }

  static Color get onSecondaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.onSecondaryContainerAdsMah;
    }

    return Theme01FlavorsColorsDark.onSecondaryContainerAdsMah;
  }

  static Color get tertiary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.tertiaryAdsMah;
    }

    return Theme01FlavorsColorsDark.tertiaryAdsMah;
  }

  static Color get onTertiary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.onTertiaryAdsMah;
    }

    return Theme01FlavorsColorsDark.onTertiaryAdsMah;
  }

  static Color get tertiaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.tertiaryContainerAdsMah;
    }

    return Theme01FlavorsColorsDark.tertiaryContainerAdsMah;
  }

  static Color get onTertiaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.onTertiaryContainerAdsMah;
    }

    return Theme01FlavorsColorsDark.onTertiaryContainerAdsMah;
  }

  static Color get error {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.errorAdsMah;
    }

    return Theme01FlavorsColorsDark.errorAdsMah;
  }

  static Color get onError {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.onErrorAdsMah;
    }

    return Theme01FlavorsColorsDark.onErrorAdsMah;
  }

  static Color get errorContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.errorContainerAdsMah;
    }

    return Theme01FlavorsColorsDark.errorContainerAdsMah;
  }

  static Color get onErrorContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.onErrorContainerAdsMah;
    }

    return Theme01FlavorsColorsDark.onErrorContainerAdsMah;
  }

  static Color get surface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.surfaceAdsMah;
    }

    return Theme01FlavorsColorsDark.surfaceAdsMah;
  }

  static Color get onSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.onSurfaceAdsMah;
    }

    return Theme01FlavorsColorsDark.onSurfaceAdsMah;
  }

  static Color get surfaceDim {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.surfaceDimAdsMah;
    }

    return Theme01FlavorsColorsDark.surfaceDimAdsMah;
  }

  static Color get surfaceBright {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.surfaceBrightAdsMah;
    }

    return Theme01FlavorsColorsDark.surfaceBrightAdsMah;
  }

  static Color get surfaceContainerLowest {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.surfaceContainerLowestAdsMah;
    }

    return Theme01FlavorsColorsDark.surfaceContainerLowestAdsMah;
  }

  static Color get surfaceContainerLow {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.surfaceContainerLowAdsMah;
    }

    return Theme01FlavorsColorsDark.surfaceContainerLowAdsMah;
  }

  static Color get surfaceContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.surfaceContainerAdsMah;
    }

    return Theme01FlavorsColorsDark.surfaceContainerAdsMah;
  }

  static Color get surfaceContainerHigh {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.surfaceContainerHighAdsMah;
    }

    return Theme01FlavorsColorsDark.surfaceContainerHighAdsMah;
  }

  static Color get surfaceContainerHighest {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.surfaceContainerHighestAdsMah;
    }

    return Theme01FlavorsColorsDark.surfaceContainerHighestAdsMah;
  }

  static Color get onSurfaceVariant {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.onSurfaceVariantAdsMah;
    }

    return Theme01FlavorsColorsDark.onSurfaceVariantAdsMah;
  }

  static Color get outline {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.outlineAdsMah;
    }

    return Theme01FlavorsColorsDark.outlineAdsMah;
  }

  static Color get outlineVariant {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.outlineVariantAdsMah;
    }

    return Theme01FlavorsColorsDark.outlineVariantAdsMah;
  }

  static Color get shadow {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.shadowAdsMah;
    }

    return Theme01FlavorsColorsDark.shadowAdsMah;
  }

  static Color get scrim {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.scrimAdsMah;
    }

    return Theme01FlavorsColorsDark.scrimAdsMah;
  }

  static Color get inverseSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.inverseSurfaceAdsMah;
    }

    return Theme01FlavorsColorsDark.inverseSurfaceAdsMah;
  }

  static Color get onInverseSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.onInverseSurfaceAdsMah;
    }

    return Theme01FlavorsColorsDark.onInverseSurfaceAdsMah;
  }

  static Color get inversePrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.inversePrimaryAdsMah;
    }

    return Theme01FlavorsColorsDark.inversePrimaryAdsMah;
  }

  static Color get surfaceTint {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.adsMah) {
      return Theme01FlavorsColorsDark.surfaceTintAdsMah;
    }

    return Theme01FlavorsColorsDark.surfaceTintAdsMah;
  }
}
