import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../notification_upsert_controller.dart';
import '../ui/notification_upsert_ui_state.dart';

final notificationUpsertControllerProvider = NotifierProvider.autoDispose<NotificationUpsertController, NotificationUpsertUiState>(
  () {
    return NotificationUpsertController();
  },
);
