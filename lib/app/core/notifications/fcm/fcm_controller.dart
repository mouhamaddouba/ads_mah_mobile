import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import '../notifications_initializer.dart';
import 'fcm_initializer.dart';
import 'fcm_utils.dart';

abstract class FcmController {
  @pragma('vm:entry-point')
  static Future<void> firebaseMessagingBackgroundHandler(
    RemoteMessage remoteMessage,
  ) async {
    WidgetsFlutterBinding.ensureInitialized();

    await NotificationsInitializer.init();
    await FcmInitializer.init();

    FcmUtils.showNotificationFromRemote(
      remoteMessage: remoteMessage,
    );
  }
}
