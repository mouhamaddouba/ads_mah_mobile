import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../ads_controller.dart';
import '../ui/ads_ui_state.dart';

final adsControllerProvider = NotifierProvider.autoDispose<AdsController, AdsUiState>(
  () {
    return AdsController();
  },
);