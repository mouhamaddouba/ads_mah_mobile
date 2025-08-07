import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../application/services/notifications_service.dart';

final notificationsServiceProvider = Provider.autoDispose<NotificationsService>(
  (ref) {
    return NotificationsService(
      ref: ref,
    );
  },
);
