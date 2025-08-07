import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final appAssetsProvider = Provider<AppAssets>(
  (ref) {
    return AppAssets.getInstance();
  },
);
