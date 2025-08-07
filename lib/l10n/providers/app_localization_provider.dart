import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_localization.dart';

final appLocalizationProvider = Provider<AppLocalization>(
  (ref) {
    final appStorage = ref.read(
      appStorageProvider,
    );

    return AppLocalization.getInstance(
      appStorage: appStorage,
      ref: ref,
    );
  },
);
