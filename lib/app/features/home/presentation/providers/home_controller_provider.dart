import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../home_controller.dart';
import '../ui/home_ui_state.dart';

final homeControllerProvider = NotifierProvider.autoDispose<HomeController, HomeUiState>(
  () {
    return HomeController();
  },
);
