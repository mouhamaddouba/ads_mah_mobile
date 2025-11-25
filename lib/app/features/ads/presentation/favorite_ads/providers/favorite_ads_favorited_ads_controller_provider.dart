import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../ads/ads_controller.dart';

final favoriteAdsFavoritedAdsControllerProvider = Provider<AdsController>(
  (
    Ref ref,
  ) {
    return AdsController();
  },
  // dependencies: [
  //
  // ],
);