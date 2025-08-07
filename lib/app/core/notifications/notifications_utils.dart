import 'package:awesome_notifications/awesome_notifications.dart';

import 'constants/notifications_constants.dart';
import 'enums/notification_channel_enum.dart';

abstract class NotificationsUtils {
  static Future<bool> create({
    required int id,
    NotificationChannelEnum channel = NotificationChannelEnum.main,
    required String title,
    String? body,
    String? summary,
    double? progress,
    Map<String, String?>? payload,
    NotificationCategory category = NotificationCategory.Status,
    bool isLocked = false,
    NotificationLayout? notificationLayout,
    ActionType actionType = ActionType.Default,
    String? icon,
    String? largeIcon,
    String? bigPicture,
    NotificationSchedule? schedule,
    List<NotificationActionButton>? actionButtons,
    Map<String, NotificationLocalization>? localizations,
  }) async {
    return AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: id,
        channelKey: channel.key,
        title: title,
        body: body,
        summary: summary,
        payload: payload,
        progress: progress,
        category: category,
        locked: isLocked,
        notificationLayout: bigPicture != null ? NotificationLayout.BigPicture : notificationLayout ?? NotificationLayout.Default,
        actionType: actionType,
        icon: icon,
        largeIcon: largeIcon,
        bigPicture: bigPicture,
      ),
      schedule: schedule,
      actionButtons: actionButtons,
      localizations: localizations,
    );
  }

  static Future<bool> progress({
    required int id,
    NotificationChannelEnum channel = NotificationChannelEnum.main,
    required String title,
    String? body,
    Map<String, String?>? payload,
    double? progress,
    String? downloadActionLabel,
    bool isInProgress = true,
  }) async {
    final isDone = progress == 100.0;

    return create(
      id: id,
      channel: channel,
      title: title,
      body: body,
      payload: payload,
      progress: progress,
      category: isDone ? NotificationCategory.Status : NotificationCategory.Progress,
      actionButtons: isDone
          ? null
          : [
              // ToggleDownloadStatus
              NotificationActionButton(
                key: isInProgress ? NotificationsConstants.togglePauseDownloadActionKey : NotificationsConstants.toggleResumeDownloadActionKey,
                label: isInProgress ? 'Pause' : 'Resume',
                icon: NotificationsConstants.notificationDefaultIcon,
                autoDismissible: false,
                showInCompactView: false,
                actionType: ActionType.KeepOnTop,
              )
            ],
      notificationLayout: NotificationLayout.ProgressBar,
      isLocked: !isDone && isInProgress,
    );
  }
}
