enum AdTypeEnum {
  supply(
    key: 'an_offer',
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