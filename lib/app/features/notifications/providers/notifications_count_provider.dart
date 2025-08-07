import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'notifications_service_provider.dart';

final notificationsCountProvider = StateProvider<int>(
  (ref) {
    final notificationsService = ref.read(
      notificationsServiceProvider,
    );

    return notificationsService.count;
  },
);
