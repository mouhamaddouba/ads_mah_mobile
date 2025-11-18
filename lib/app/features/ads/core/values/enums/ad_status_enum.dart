enum AdStatusEnum {
  published(
    key: 'published',
  ),
  ;

  final String key;

  const AdStatusEnum({
    required this.key,
  });
}