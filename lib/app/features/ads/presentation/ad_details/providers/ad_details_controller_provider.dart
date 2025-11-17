import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../ad_details_controller.dart';
import '../ui/ad_details_ui_state.dart';

final adDetailsControllerProvider = NotifierProvider.autoDispose<AdDetailsController, AdDetailsUiState>(
  () {
    return AdDetailsController();
  },
);