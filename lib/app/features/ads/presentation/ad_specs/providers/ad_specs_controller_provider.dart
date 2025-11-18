import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../ad_specs_controller.dart';
import '../ui/ad_specs_ui_state.dart';

final adSpecsControllerProvider = NotifierProvider.autoDispose<AdSpecsController, AdSpecsUiState>(
  () {
    return AdSpecsController();
  },
);