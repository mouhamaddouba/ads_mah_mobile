enum AdTypeEnum {
  supply(
    key: 'on_offer',
  ),
  demand(
    key: 'wanted',
  ),
  ;

  final String key;

  const AdTypeEnum({
    required this.key,
  });
}