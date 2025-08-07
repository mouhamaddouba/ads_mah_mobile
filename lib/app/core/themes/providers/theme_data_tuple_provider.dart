import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_themes.dart';
import '../themes_data/theme_01/theme_data_01_dark.dart';
import '../themes_data/theme_01/theme_data_01_light.dart';
import 'theme_name_provider.dart';

final themeDataTupleProvider = StateProvider<Tuple2<ThemeData, ThemeData>>(
  (ref) {
    final themeName = ref.watch(
      themeNameProvider,
    );

    if (themeName == AppThemesKeys.theme01) {
      return Tuple2(
        themeData01Light,
        themeData01Dark,
      );
    }

    return Tuple2(
      themeData01Light,
      themeData01Dark,
    );
  },
);
