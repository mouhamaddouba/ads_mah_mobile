import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../forgot_password_controller.dart';
import '../ui/forgot_password_ui_state.dart';

final forgotPasswordControllerProvider = NotifierProvider.autoDispose<ForgotPasswordController, ForgotPasswordUiState>(
  () {
    return ForgotPasswordController();
  },
);
