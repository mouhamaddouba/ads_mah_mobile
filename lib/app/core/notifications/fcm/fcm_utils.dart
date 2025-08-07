import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/features/notifications/providers/notifications_service_provider.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:universal_io/io.dart';

import '../../log/app_log_utils.dart';
import '../notifications_utils.dart';
import 'fcm_controller.dart';

abstract class FcmUtils {
  static bool _isInitialized = false;

  static late WidgetRef ref;

  static void setRef({
    required WidgetRef ref,
  }) {
    FcmUtils.ref = ref;
  }

  static Future<bool> init() async {
    if (_isInitialized) {
      return true;
    }

    try {
      FirebaseMessaging.onBackgroundMessage(
        FcmController.firebaseMessagingBackgroundHandler,
      );

      await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );

      FirebaseMessaging.onMessage.listen(
        (RemoteMessage remoteMessage) {
          showNotificationFromRemote(
            remoteMessage: remoteMessage,
          );
        },
      );

      FirebaseMessaging.onMessageOpenedApp.listen(
        (RemoteMessage message) {
          // Handle app open from notification

          // Navigator.pushNamed(
          //   context,
          //   '/message',
          //   arguments: MessageArguments(
          //     message,
          //     true,
          //   ),
          // );
        },
      );

      FirebaseMessaging.instance.onTokenRefresh.listen(
        (String token) {
          // TODO: Send token to your server
        },
      );

      // Get the token
      // final token = await FirebaseMessaging.instance.getToken();

      _isInitialized = true;

      return true;
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        message: 'FCM not initialized correctly',
        exception: exception,
        stackTrace: stackTrace,
      );
    }

    return false;
  }

  static void showNotificationFromRemote({
    required RemoteMessage remoteMessage,
  }) {
    _increaseNotificationsCount();

    // final notification = remoteMessage.notification;
    // final imageUrl = _getImageUrl(
    //   remoteMessage: remoteMessage,
    // );

    final data = remoteMessage.data;
    final notificationEntityId = data['id'] as String?;
    final notificationEntityTitle = data['title'] as String?;
    final notificationEntityBody = data['body'] as String?;
    final notificationEntityImageUrl = data['imageUrl'] as String?;

    NotificationsUtils.create(
      id: notificationEntityId.hashCode,
      title: notificationEntityTitle ?? '',
      body: notificationEntityBody,
      bigPicture: notificationEntityImageUrl,
    );
  }

  static String? _getImageUrl({
    required RemoteMessage remoteMessage,
  }) {
    final androidNotification = remoteMessage.notification?.android;
    final appleNotification = remoteMessage.notification?.apple;
    final webNotification = remoteMessage.notification?.web;

    if (Platform.isAndroid) {
      return androidNotification?.imageUrl;
    }

    if (Platform.isIOS || Platform.isMacOS) {
      return appleNotification?.imageUrl;
    }

    if (kIsWeb) {
      return webNotification?.image;
    }

    return null;
  }

  static Future<void> _increaseNotificationsCount() async {
    try {
      // While app foreground and update UI
      final notificationsService = ref.read(
        notificationsServiceProvider,
      );
      notificationsService.increase();
    } catch (exception, stackTrace) {
      // While app background and not 'ref'
      final appStorage = AppStorage.getInstance();
      final notificationsCount = appStorage.read<int>(
        key: AppStorageKeys.notificationsCount,
        defaultValue: 0,
      );
      await appStorage.write(
        key: AppStorageKeys.notificationsCount,
        value: notificationsCount + 1,
      );

      AppLogUtils.errorLog(
        exception: exception,
        stackTrace: stackTrace,
      );

      // rethrow;
    }
  }
}
