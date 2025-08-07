import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:ads_mah_mobile/app/core/themes/app_themes.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final appThemesProvider = Provider<AppThemes>(
  (ref) {
    final appStorage = ref.read(
      appStorageProvider,
    );

    return AppThemes.getInstance(
      ref: ref,
      appStorage: appStorage,
    );
  },
);
