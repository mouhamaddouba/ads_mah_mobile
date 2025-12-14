import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../my_ads_controller.dart';
import '../ui/my_ads_ui_state.dart';

final myAdsControllerProvider = NotifierProvider.autoDispose<MyAdsController, MyAdsUiState>(
  () {
    return MyAdsController();
  },
);