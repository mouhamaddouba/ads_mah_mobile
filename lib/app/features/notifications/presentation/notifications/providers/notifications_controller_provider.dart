import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../notifications_controller.dart';
import '../ui/notifications_ui_state.dart';

final notificationsControllerProvider = NotifierProvider.autoDispose<NotificationsController, NotificationsUiState>(
  () {
    return NotificationsController();
  },
);
