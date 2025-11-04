enum AdStatusEnum {
  toPublish(
    key: 'published',
  ),
  toPublishDraft(
    key: 'published',
  ),
  published(
    key: 'published',
  ),
  ;

  final String key;

  const AdStatusEnum({
    required this.key,
  });
}