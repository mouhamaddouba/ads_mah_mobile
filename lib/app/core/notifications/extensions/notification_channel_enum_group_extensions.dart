import 'package:awesome_notifications/awesome_notifications.dart';

import '../enums/notification_channel_group_enum.dart';

extension NotificationChannelGroupEnumExtensions on NotificationChannelGroupEnum {
  NotificationChannelGroup get toChannelGroup => NotificationChannelGroup(
        channelGroupKey: key,
        channelGroupName: name,
      );
}
