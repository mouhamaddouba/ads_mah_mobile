import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../splash_controller.dart';
import '../ui/splash_ui_state.dart';

final splashControllerProvider = NotifierProvider.autoDispose<SplashController, SplashUiState>(
  () {
    return SplashController();
  },
);
