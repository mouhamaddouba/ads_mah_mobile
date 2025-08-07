import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/data_sources/notifications_local_data_source.dart';

final notificationsLocalDataSourceProvider = Provider.autoDispose<NotificationsLocalDataSource>(
  (ref) {
    return NotificationsLocalDataSourceImpl();
  },
);
