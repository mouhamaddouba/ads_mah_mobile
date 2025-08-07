import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../register_controller.dart';
import '../ui/register_ui_state.dart';

final registerControllerProvider = NotifierProvider.autoDispose<RegisterController, RegisterUiState>(
  () {
    return RegisterController();
  },
);
