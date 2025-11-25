import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../favorite_ads_controller.dart';
import '../ui/favorite_ads_ui_state.dart';

final favoriteAdsControllerProvider =
    NotifierProvider.autoDispose<FavoriteAdsController, FavoriteAdsUiState>(
  () {
    return FavoriteAdsController();
  },
);