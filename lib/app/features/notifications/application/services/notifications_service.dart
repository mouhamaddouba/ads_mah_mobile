import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';

import '../../providers/notifications_count_provider.dart';

class NotificationsService {
  final Ref ref;

  NotificationsService({
    required this.ref,
  });

  int get count {
    final appStorage = ref.read(
      appStorageProvider,
    );
    return appStorage.read<int>(
      key: AppStorageKeys.notificationsCount,
      defaultValue: 0,
    );
  }

  Future<void> increase() async {
    final notificationsCount = count + 1;

    final appStorage = ref.read(
      appStorageProvider,
    );
    await appStorage.write(
      key: AppStorageKeys.notificationsCount,
      value: notificationsCount,
    );

    final notificationsCountNotifier = ref.read(
      notificationsCountProvider.notifier,
    );
    notificationsCountNotifier.state = notificationsCount;
  }

  Future<void> clear() async {
    final appStorage = ref.read(
      appStorageProvider,
    );
    await appStorage.write(
      key: AppStorageKeys.notificationsCount,
      value: 0,
    );

    final notificationsCountNotifier = ref.read(
      notificationsCountProvider.notifier,
    );
    notificationsCountNotifier.state = 0;
  }
}
