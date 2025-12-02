import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../ads_search_controller.dart';
import '../ui/ads_search_ui_state.dart';

final adsSearchControllerProvider = NotifierProvider.autoDispose<AdsSearchController, AdsSearchUiState>(
  () {
    return AdsSearchController();
  },
);