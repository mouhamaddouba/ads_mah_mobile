import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';

import '../../values/app_colors.dart';
import 'notification_channel_group_enum.dart';

enum NotificationChannelEnum {
  main(
    key: 'main',
    name: 'Main Channel',
    description: 'Receive updates and announcements from the app',
    channelGroup: NotificationChannelGroupEnum.general,
    ledColor: AppColors.white01,
    defaultColor: null,
    channelShowBadge: true,
    importance: NotificationImportance.Max,
  ),
  download(
    key: 'download',
    name: 'Download Channel',
    description: 'Stay informed about the status of your downloads',
    channelGroup: NotificationChannelGroupEnum.general,
    ledColor: AppColors.white01,
    defaultColor: null,
    channelShowBadge: false,
    importance: NotificationImportance.Default,
  ),
  ;

  final String key;
  final String name;
  final String description;
  final NotificationChannelGroupEnum channelGroup;
  final Color ledColor;
  final Color? defaultColor;
  final bool channelShowBadge;
  final NotificationImportance? importance;

  const NotificationChannelEnum({
    required this.key,
    required this.name,
    required this.description,
    required this.channelGroup,
    required this.ledColor,
    required this.defaultColor,
    required this.channelShowBadge,
    required this.importance,
  });
}
