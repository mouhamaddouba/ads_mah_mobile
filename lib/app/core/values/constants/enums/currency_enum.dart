enum CurrencyEnum {
  syria(
    key: 'S.P',
    text: 'ليرة سورية',
  ),
  ;

  final String key;
  final String text;

  const CurrencyEnum({
    required this.key,
    required this.text,
  });
}
