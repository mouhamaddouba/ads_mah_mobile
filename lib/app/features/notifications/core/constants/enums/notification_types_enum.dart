enum NotificationsTypeTopicEnum {
  all(
    type: '',
    topic: '',
    key: 'all',
  ),
  mine(
    type: 'SpecificUsers',
    topic: '',
    key: 'mine',
  ),
  app(
    type: 'Topic',
    topic: 'App',
    key: 'app',
  ),
  ;

  final String type;
  final String topic;
  final String key;

  const NotificationsTypeTopicEnum({
    required this.type,
    required this.topic,
    required this.key,
  });
}
