import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../notification_details_controller.dart';
import '../ui/notification_details_ui_state.dart';

final notificationDetailsControllerProvider = NotifierProvider.autoDispose<NotificationDetailsController, NotificationDetailsUiState>(
  () {
    return NotificationDetailsController();
  },
);
