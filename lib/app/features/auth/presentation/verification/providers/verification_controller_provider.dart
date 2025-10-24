import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../verification_controller.dart';
import '../ui/verification_ui_state.dart';

final verificationControllerProvider = NotifierProvider.autoDispose<VerificationController, VerificationUiState>(
  () {
    return VerificationController();
  },
);