import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../ads_filter_controller.dart';
import '../ui/ads_filter_ui_state.dart';

final adsFilterControllerProvider = NotifierProvider<AdsFilterController, AdsFilterUiState>(
  () {
    return AdsFilterController();
  },
);