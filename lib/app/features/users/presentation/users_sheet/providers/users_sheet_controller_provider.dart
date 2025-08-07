import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../ui/users_sheet_ui_state.dart';
import '../users_sheet_controller.dart';

final usersSheetControllerProvider = NotifierProvider.autoDispose<UsersSheetController, UsersSheetUiState>(
  () {
    return UsersSheetController();
  },
);
