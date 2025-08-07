import 'package:ads_mah_mobile/app/core/local_db/app_local_data_source.dart';
import 'package:ads_mah_mobile/app/core/local_db/app_local_data_source_impl.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_adapter_enum.dart';
import 'package:ads_mah_mobile/app/features/notifications/data/models/local/notification_entity.dart';

abstract class NotificationsLocalDataSource extends AppLocalDataSource<NotificationEntity> {
  Future<List<NotificationEntity>> getAllByTypeAndTopic({
    required String type,
    required String topic,
    required String search,
  });
}

class NotificationsLocalDataSourceImpl extends AppLocalDataSourceImpl<NotificationEntity> implements NotificationsLocalDataSource {
  NotificationsLocalDataSourceImpl()
      : super(
          boxName: AppHiveAdapterEnum.notificationAdapter.boxName,
        );

  @override
  Future<List<NotificationEntity>> getAllByTypeAndTopic({
    required String type,
    required String topic,
    required String search,
  }) {
    return getAll(
      predicate: (entity) {
        final typeCondition = type.isEmpty || entity.type == type;
        final topicCondition = topic.isEmpty ||
            entity.topics.isEmpty ||
            entity.topics.contains(
              topic,
            );
        final searchCondition = search.isEmpty ||
            entity.title.contains(
              search,
            );

        return typeCondition && topicCondition && searchCondition;
      },
      withOrderByCreatedAt: true,
      isAsc: false,
    );
  }
}
