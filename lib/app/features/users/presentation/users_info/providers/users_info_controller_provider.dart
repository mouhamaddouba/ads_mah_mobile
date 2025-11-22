import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../ui/users_info_ui_state.dart';
import '../users_info_controller.dart';

final usersInfoControllerProvider = NotifierProvider.autoDispose<UsersInfoController, UsersInfoUiState>(
  () {
    return UsersInfoController();
  },
);