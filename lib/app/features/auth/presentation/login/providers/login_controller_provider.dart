import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../login_controller.dart';
import '../ui/login_ui_state.dart';

final loginControllerProvider = NotifierProvider.autoDispose<LoginController, LoginUiState>(
  () {
    return LoginController();
  },
);
