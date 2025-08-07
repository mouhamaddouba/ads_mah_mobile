import 'package:ads_mah_mobile/app/core/themes/providers/theme_mode_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final isDarkModeProvider = StateProvider<bool>(
  (ref) {
    final themeMode = ref.watch(
      themeModeProvider,
    );

    return themeMode == ThemeMode.dark;
  },
);
