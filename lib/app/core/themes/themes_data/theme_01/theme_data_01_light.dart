import 'package:ads_mah_mobile/app/core/motion/app_depth_page_transitions.dart';
import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/themes/themes_data/theme_01/theme_01_colors_light.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_fonts.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:flutter/material.dart';

import 'theme_01_flavors_colors_light.dart';
import 'theme_01_scheme_light.dart';

final themeData01Light = ThemeData(
  useMaterial3: true,
  // Same paper-stack transition (with edge swipe back) on every platform
  pageTransitionsTheme: const PageTransitionsTheme(
    builders: {
      TargetPlatform.android: AppDepthPageTransitionsBuilder(),
      TargetPlatform.iOS: AppDepthPageTransitionsBuilder(),
      TargetPlatform.macOS: AppDepthPageTransitionsBuilder(),
      TargetPlatform.windows: AppDepthPageTransitionsBuilder(),
      TargetPlatform.linux: AppDepthPageTransitionsBuilder(),
      TargetPlatform.fuchsia: AppDepthPageTransitionsBuilder(),
    },
  ),
  fontFamily: AppFonts.family,
  colorScheme: theme01SchemeLight,
  scaffoldBackgroundColor: Theme01FlavorsColorsLight.scaffoldBackgroundColor,
  // 0xfffafafa
  applyElevationOverlayColor: true,
  brightness: Brightness.light,
  canvasColor: AppColors.white01,
  cardColor: theme01SchemeLight.surface,
  indicatorColor: AppColors.indicator,
  dividerColor: AppColors.gray01,
  focusColor: theme01SchemeLight.primary,
  hoverColor: theme01SchemeLight.primary.applyOpacity(
    value: AppConstants.opacity_03,
  ),
  highlightColor: theme01SchemeLight.primary.applyOpacity(
    value: AppConstants.opacity_03,
  ),
  splashColor: AppColors.transparent,
  unselectedWidgetColor: theme01SchemeLight.surface,
  disabledColor: AppColors.gray01,
  appBarTheme: AppBarTheme(
    elevation: 0,
    toolbarTextStyle: null,
    color: null,
    backgroundColor: Theme01FlavorsColorsLight.scaffoldBackgroundColor,
    titleTextStyle: null,
    centerTitle: false,
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: theme01SchemeLight.surface,
    unselectedItemColor: AppColors.transparent,
    // selectedItemColor: theme01SchemeLight.primary.applyOpacity(
    //   value: AppConstants.opacity_05,
    // ),
    selectedItemColor: theme01SchemeLight.primary,

    selectedIconTheme: IconThemeData(
      size: AppDimensions.iconSize24,
      color: theme01SchemeLight.secondary,
    ),
    unselectedIconTheme: IconThemeData(
      size: AppDimensions.iconSize24,
      // color: theme01SchemeLight.secondary,
      color: theme01SchemeLight.primary,
    ),
    elevation: AppDimensions.zero,
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    foregroundColor: theme01SchemeLight.onPrimary,
    backgroundColor: theme01SchemeLight.primary,
    focusColor: theme01SchemeLight.primary.applyOpacity(
      value: AppConstants.opacity_03,
    ),
    hoverColor: theme01SchemeLight.primary.applyOpacity(
      value: AppConstants.opacity_03,
    ),
    splashColor: AppColors.gray01.applyOpacity(
      value: AppConstants.opacity_03,
    ),
    elevation: AppDimensions.elevation08,
    focusElevation: AppDimensions.elevation08,
    hoverElevation: AppDimensions.elevation08,
    disabledElevation: AppDimensions.zero,
    highlightElevation: AppDimensions.elevation16,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(
        Radius.circular(
          AppDimensions.radius08,
        ),
      ),
    ),
    enableFeedback: true,
    iconSize: AppDimensions.iconSize24,
    sizeConstraints: BoxConstraints.tight(
      const Size(
        AppDimensions.width56,
        AppDimensions.height56,
      ),
    ),
    smallSizeConstraints: BoxConstraints.tight(
      const Size(
        AppDimensions.width40,
        AppDimensions.height40,
      ),
    ),
    largeSizeConstraints: BoxConstraints.tight(
      const Size(
        AppDimensions.width64,
        AppDimensions.height64,
      ),
    ),
    extendedSizeConstraints: BoxConstraints.tight(
      const Size(
        AppDimensions.width156,
        AppDimensions.height36,
      ),
    ),
    extendedIconLabelSpacing: 8.0,
    extendedPadding: const EdgeInsets.symmetric(
      horizontal: AppDimensions.marginOrPadding16,
    ),
    extendedTextStyle: const TextStyle(
      fontSize: AppDimensions.fontSize14,
      fontWeight: FontWeight.w500,
      color: AppColors.black00,
    ),
    mouseCursor: WidgetStateProperty.all<MouseCursor?>(
      SystemMouseCursors.click,
    ),
  ),
  textTheme: TextTheme(
    displayLarge: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
    displayMedium: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
    displaySmall: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
    headlineMedium: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
    headlineSmall: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
    headlineLarge: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
    titleLarge: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
    titleMedium: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
    titleSmall: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
    bodyMedium: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
    bodySmall: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
    bodyLarge: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
    labelLarge: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
    labelMedium: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
    labelSmall: TextStyle(
      color: Theme01ColorsLight.textPrimary,
    ),
  ),
  textSelectionTheme: const TextSelectionThemeData(),
  tooltipTheme: const TooltipThemeData(
    textStyle: TextStyle(
      fontSize: AppDimensions.fontSize16,
      fontWeight: FontWeight.w500,
      // color: AppColors.surfaceLight,
      fontFamily: AppFonts.defaultFont,
    ),
  ),
);
