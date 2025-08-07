import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:ads_mah_mobile/app/core/notifications/extensions/notification_channel_enum_extensions.dart';
import 'package:ads_mah_mobile/app/core/notifications/extensions/notification_channel_enum_group_extensions.dart';

import '../log/app_log_utils.dart';
import 'constants/notifications_constants.dart';
import 'enums/notification_channel_enum.dart';
import 'enums/notification_channel_group_enum.dart';
import 'notifications_controller.dart';

abstract class NotificationsInitializer {
  static bool _isInitialized = false;

  static Future<void> init() async {
    if (_isInitialized) {
      return;
    }

    final isAllowed = await _isAllowed();
    if (!isAllowed) {
      return;
    }

    final isInitialized = await _initialize();
    if (!isInitialized) {
      return;
    }

    final areListenersReady = await _setListeners();
    if (!areListenersReady) {
      return;
    }

    _isInitialized = true;
  }

  static Future<bool> _isAllowed() async {
    var isAllowed = await AwesomeNotifications().isNotificationAllowed();
    if (isAllowed) {
      return true;
    }

    isAllowed = await AwesomeNotifications().requestPermissionToSendNotifications();
    if (isAllowed) {
      return true;
    }

    AppLogUtils.errorLog(
      message: 'Notifications permission not granted',
    );

    return false;
  }

  static Future<bool> _initialize() async {
    final isInitialized = await AwesomeNotifications().initialize(
      NotificationsConstants.notificationDefaultIcon,
      [
        NotificationChannelEnum.main.toChannel,
        NotificationChannelEnum.download.toChannel,
      ],
      channelGroups: [
        NotificationChannelGroupEnum.general.toChannelGroup,
      ],
      debug: false, // kDebugMode,
    );

    if (isInitialized) {
      return true;
    }

    AppLogUtils.errorLog(
      message: 'Notifications initialization failed',
    );

    return false;
  }

  static Future<bool> _setListeners() async {
    final areListenersReady = await AwesomeNotifications().setListeners(
      onActionReceivedMethod: NotificationsController.onActionReceivedMethod,
      onNotificationCreatedMethod: NotificationsController.onNotificationCreatedMethod,
      onNotificationDisplayedMethod: NotificationsController.onNotificationDisplayedMethod,
      onDismissActionReceivedMethod: NotificationsController.onDismissActionReceivedMethod,
    );

    if (areListenersReady) {
      return true;
    }

    AppLogUtils.errorLog(
      message: 'Notifications listeners not ready',
    );

    return false;
  }
}
