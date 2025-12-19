enum AdStatusEnum {
  published(
    key: 'published',
  ),
  paused(
    key: 'paused',
  ),
  draft(
    key: 'draft',
  ),
  ;

  final String key;

  const AdStatusEnum({
    required this.key,
  });
}