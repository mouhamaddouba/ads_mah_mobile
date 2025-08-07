import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final appStorageProvider = Provider<AppStorage>(
  (ref) {
    return AppStorage.getInstance();
  },
);
