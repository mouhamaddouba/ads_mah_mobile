import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final themeModeProvider = StateProvider<ThemeMode>(
  (ref) {
    final appStorage = ref.read(
      appStorageProvider,
    );

    final isDarkMode = appStorage.read<bool>(
      key: AppStorageKeys.isDarkMode,
      defaultValue: false,
    );

    return isDarkMode ? ThemeMode.dark : ThemeMode.light;
  },
);
