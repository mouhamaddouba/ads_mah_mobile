import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import '../../log/app_log_utils.dart';
import '../../storage/app_storage.dart';

abstract class FcmTopicsUtils {
  static Future<void> store({
    required String topic,
  }) async {
    final topics = await getAll();

    topics.add(
      topic,
    );

    await AppStorage.getInstance().writeSecure<List<String>>(
      key: AppStorageKeys.fcmTopics,
      value: topics.toSet().toList(),
    );
  }

  static Future<List<String>> getAll() async {
    final topicsEncoded = await AppStorage.getInstance().readSecure<List<dynamic>>(
      key: AppStorageKeys.fcmTopics,
      defaultValue: <String>[],
    );

    return topicsEncoded
        .map(
          (e) => e.toString(),
        )
        .toList();
  }

  ///region Topics subscriptions

  static const maxRetryAttempts = 3;
  static const retryDelay = Duration(
    seconds: 2,
  );

  static Future<void> subscribeTopics({
    required List<String> topics,
  }) async {
    for (final topic in topics) {
      await _retrySubscribeTopic(
        topic: topic,
      );
    }
  }

  static Future<void> unSubscribeTopics({
    required List<String> topics,
  }) async {
    for (final topic in topics) {
      await _retryUnsubscribeTopic(
        topic: topic,
      );
    }
  }

  static Future<void> _retrySubscribeTopic({
    required String topic,
    int attempt = 1,
  }) async {
    try {
      await FirebaseMessaging.instance.subscribeToTopic(
        topic,
      );

      await FcmTopicsUtils.store(
        topic: topic,
      );

      'Subscribed to $topic'.log();
    } catch (e) {
      if (attempt < maxRetryAttempts) {
        'Failed to subscribe to $topic, retrying in $retryDelay... (Attempt $attempt)'.log();

        await Future.delayed(
          retryDelay,
        );

        await _retrySubscribeTopic(
          topic: topic,
          attempt: attempt + 1,
        );
      } else {
        AppLogUtils.errorLog(
          message: 'Failed to subscribe to $topic after $maxRetryAttempts attempts',
          exception: e,
        );
      }
    }
  }

  static Future<void> _retryUnsubscribeTopic({
    required String topic,
    int attempt = 1,
  }) async {
    try {
      await FirebaseMessaging.instance.unsubscribeFromTopic(
        topic,
      );

      'Unsubscribed from $topic'.log();
    } catch (e) {
      if (attempt < maxRetryAttempts) {
        'Failed to unsubscribe from $topic, retrying in $retryDelay... (Attempt $attempt)'.log();

        await Future.delayed(
          retryDelay,
        );

        await _retryUnsubscribeTopic(
          topic: topic,
          attempt: attempt + 1,
        );
      } else {
        AppLogUtils.errorLog(
          message: 'Failed to unsubscribe from $topic after $maxRetryAttempts attempts',
          exception: e,
        );
      }
    }
  }

  ///endregion Topics subscriptions
}
