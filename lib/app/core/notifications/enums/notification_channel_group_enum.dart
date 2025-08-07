enum NotificationChannelGroupEnum {
  general(
    key: 'general',
    name: 'General Group',
  );

  final String key;
  final String name;

  const NotificationChannelGroupEnum({
    required this.key,
    required this.name,
  });
}
