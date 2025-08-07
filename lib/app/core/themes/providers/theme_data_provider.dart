import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_themes.dart';
import '../themes_data/theme_01/theme_data_01_dark.dart';
import '../themes_data/theme_01/theme_data_01_light.dart';
import 'is_dark_mode_provider.dart';
import 'theme_name_provider.dart';

final themeDataProvider = StateProvider<ThemeData>(
  (ref) {
    final themeName = ref.watch(
      themeNameProvider,
    );

    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    if (themeName == AppThemesKeys.theme01) {
      if (isDarkMode) {
        return themeData01Dark;
      } else {
        return themeData01Light;
      }
    }

    if (isDarkMode) {
      return themeData01Dark;
    } else {
      return themeData01Light;
    }
  },
);
