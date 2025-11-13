enum AdBoostTypeEnum {
  special(
    key: 'special',
  ),
  prioritized(
    key: 'prioritized',
  ),
  urgent(
    key: 'urgent',
  ),
  ;

  final String key;

  const AdBoostTypeEnum({
    required this.key,
  });
}