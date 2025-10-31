import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../security_controller.dart';
import '../ui/security_ui_state.dart';

final securityControllerProvider = NotifierProvider.autoDispose<SecurityController, SecurityUiState>(
  () {
    return SecurityController();
  },
);