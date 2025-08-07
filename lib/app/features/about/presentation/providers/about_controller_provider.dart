import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../about_controller.dart';
import '../ui/about_ui_state.dart';

final aboutControllerProvider = NotifierProvider.autoDispose<AboutController, AboutUiState>(
  () {
    return AboutController();
  },
);
