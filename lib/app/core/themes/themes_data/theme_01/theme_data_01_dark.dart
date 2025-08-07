import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_fonts.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:flutter/material.dart';

import 'theme_01_flavors_colors_dark.dart';
import 'theme_01_scheme_dark.dart';

final themeData01Dark = ThemeData(
  useMaterial3: true,
  colorScheme: theme01SchemeDark,
  scaffoldBackgroundColor: Theme01FlavorsColorsDark.scaffoldBackgroundColor,
  applyElevationOverlayColor: false,
  brightness: Brightness.dark,
  canvasColor: AppColors.black02,
  cardColor: theme01SchemeDark.surface,
  indicatorColor: AppColors.indicator,
  dividerColor: AppColors.gray02,
  focusColor: theme01SchemeDark.primary,
  hoverColor: theme01SchemeDark.primary.applyOpacity(
    value: AppConstants.opacity_03,
  ),
  highlightColor: theme01SchemeDark.primary.applyOpacity(
    value: AppConstants.opacity_03,
  ),
  splashColor: AppColors.transparent,
  unselectedWidgetColor: theme01SchemeDark.surface,
  disabledColor: AppColors.gray01,
  appBarTheme: AppBarTheme(
    elevation: 0,
    toolbarTextStyle: null,
    color: null,
    backgroundColor: Theme01FlavorsColorsDark.scaffoldBackgroundColor,
    titleTextStyle: null,
    centerTitle: false,
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: theme01SchemeDark.surface,
    unselectedItemColor: AppColors.transparent,
    selectedItemColor: theme01SchemeDark.primary.applyOpacity(),
    selectedIconTheme: IconThemeData(
      size: AppDimensions.iconSize24,
      color: theme01SchemeDark.primary,
    ),
    unselectedIconTheme: IconThemeData(
      size: AppDimensions.iconSize24,
      color: theme01SchemeDark.secondary,
    ),
    elevation: AppDimensions.zero,
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    foregroundColor: theme01SchemeDark.onPrimary,
    backgroundColor: theme01SchemeDark.primary,
    focusColor: theme01SchemeDark.primary.applyOpacity(
      value: AppConstants.opacity_03,
    ),
    hoverColor: theme01SchemeDark.primary.applyOpacity(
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
      color: AppColors.white01,
    ),
    mouseCursor: WidgetStateProperty.all<MouseCursor?>(
      SystemMouseCursors.click,
    ),
  ),
  textTheme: const TextTheme(
      // displayLarge: TextStyle(
      //   fontSize: AppDimensions.fontSize96,
      //   fontWeight: FontWeight.w300,
      //   color: AppColors.gray01,
      // ),
      // displayMedium: TextStyle(
      //   fontSize: AppDimensions.fontSize60,
      //   fontWeight: FontWeight.w400,
      //   color: AppColors.gray01,
      // ),
      // displaySmall: TextStyle(
      //   fontSize: AppDimensions.fontSize48,
      //   fontWeight: FontWeight.w400,
      //   color: AppColors.gray01,
      // ),
      // headlineMedium: TextStyle(
      //   fontSize: AppDimensions.fontSize24,
      //   fontWeight: FontWeight.w500,
      //   color: AppColors.gray01,
      // ),
      // headlineSmall: TextStyle(
      //   fontSize: AppDimensions.fontSize18,
      //   fontWeight: FontWeight.w500,
      //   color: AppColors.gray01,
      // ),
      // headlineLarge: TextStyle(
      //   fontSize: AppDimensions.fontSize34,
      //   fontWeight: FontWeight.w500,
      //   color: AppColors.gray01,
      // ),
      // titleLarge: TextStyle(
      //   fontSize: AppDimensions.fontSize20,
      //   fontWeight: FontWeight.w500,
      //   color: AppColors.gray01,
      // ),
      // titleMedium: TextStyle(
      //   fontSize: AppDimensions.fontSize16,
      //   fontWeight: FontWeight.w500,
      //   color: AppColors.gray01,
      // ),
      // titleSmall: TextStyle(
      //   fontSize: AppDimensions.fontSize12,
      //   fontWeight: FontWeight.w500,
      //   color: AppColors.subtitleTextDark,
      // ),
      // bodyLarge: TextStyle(
      //   fontSize: AppDimensions.fontSize16,
      //   fontWeight: FontWeight.w400,
      //   color: AppColors.gray01,
      // ),
      // bodyMedium: TextStyle(
      //   fontSize: AppDimensions.fontSize14,
      //   fontWeight: FontWeight.w400,
      //   color: AppColors.gray01,
      // ),
      // bodySmall: TextStyle(
      //   fontSize: AppDimensions.fontSize12,
      //   fontWeight: FontWeight.w400,
      //   color: AppColors.gray01,
      // ),
      // labelLarge: TextStyle(
      //   fontSize: AppDimensions.fontSize14,
      //   fontWeight: FontWeight.w500,
      //   color: AppColors.labelTextDark,
      // ),
      // labelMedium: TextStyle(
      //   fontSize: AppDimensions.fontSize12,
      //   fontWeight: FontWeight.w500,
      //   color: AppColors.labelTextDark,
      // ),
      // labelSmall: TextStyle(
      //   fontSize: AppDimensions.fontSize08,
      //   fontWeight: FontWeight.w500,
      //   color: AppColors.labelTextDark,
      // ),
      ),
  textSelectionTheme: const TextSelectionThemeData(),
  tooltipTheme: TooltipThemeData(
    textStyle: TextStyle(
      fontSize: AppDimensions.fontSize16,
      fontWeight: FontWeight.w500,
      color: theme01SchemeDark.surface,
      fontFamily: AppFonts.defaultFont,
    ),
  ),
);
