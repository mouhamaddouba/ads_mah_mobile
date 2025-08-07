import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../confirm_account_controller.dart';
import '../ui/confirm_account_ui_state.dart';

final confirmAccountControllerProvider = NotifierProvider.autoDispose<ConfirmAccountController, ConfirmAccountUiState>(
  () {
    return ConfirmAccountController();
  },
);
