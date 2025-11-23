import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../ui/user_info_details_ui_state.dart';
import '../user_info_details_controller.dart';

final userInfoDetailsControllerProvider =
    NotifierProvider.autoDispose<UserInfoDetailsController, UserInfoDetailsUiState>(
  () {
    return UserInfoDetailsController();
  },
);