import 'package:awesome_notifications/awesome_notifications.dart';

import '../enums/notification_channel_enum.dart';

extension NotificationChannelEnumExtensions on NotificationChannelEnum {
  NotificationChannel get toChannel => NotificationChannel(
        channelKey: key,
        channelName: name,
        channelDescription: description,
        channelGroupKey: channelGroup.key,
        ledColor: ledColor,
        defaultColor: defaultColor,
        channelShowBadge: channelShowBadge,
        importance: importance,
      );
}
