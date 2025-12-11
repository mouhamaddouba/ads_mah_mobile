enum ComplaintTargetTypeEnum {
  ad(
    key: 'ad',
  ),
  user(
    key: 'user',
  ),
  ;

  final String key;

  const ComplaintTargetTypeEnum({
    required this.key,
  });
}