import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../reset_password_controller.dart';
import '../ui/reset_password_ui_state.dart';

final resetPasswordControllerProvider = NotifierProvider.autoDispose<ResetPasswordController, ResetPasswordUiState>(
  () {
    return ResetPasswordController();
  },
);
