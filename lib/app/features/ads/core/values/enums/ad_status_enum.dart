enum AdStatusEnum {
  published(
    key: 'published',
  ),
  paused(
    key: 'paused',
  ),
  ;

  final String key;

  const AdStatusEnum({
    required this.key,
  });
}