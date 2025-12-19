import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:ads_mah_mobile/app/graph_ql/notifications/graph_ql_notifications_queries.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/notification.dart';
import '../../providers/notifications_count_provider.dart';

class NotificationsService {
  final Ref ref;

  NotificationsService({
    required this.ref,
  });

  Future<Either<Failure, List<Notification>>> getAll() async {
    late final Either<Failure, List<Notification>> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.query(
      forceErrorAfterSeconds: 2,
      path: AppUrls.authorized,
      document: GraphQLNotificationsQueries.announcements(),
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final notificationsResponse = (result['announcements'] as List).cast<Map<String, dynamic>>();

        eitherResult = Right(
          notificationsResponse.map(
            (
              Map<String, dynamic> notificationMap,
            ) {
              final notification = Notification.fromJson(
                notificationMap,
              );
              return notification;
            },
          ).toList(),
        );
      },
      onFailure: (
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }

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