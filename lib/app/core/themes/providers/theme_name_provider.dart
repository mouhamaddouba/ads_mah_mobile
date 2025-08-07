import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_themes.dart';

final themeNameProvider = StateProvider<String>(
  (ref) {
    final appStorage = ref.read(
      appStorageProvider,
    );

    final themeName = appStorage.read<String>(
      key: AppStorageKeys.themeName,
      defaultValue: AppThemesKeys.theme01,
    );

    return themeName;
  },
);
