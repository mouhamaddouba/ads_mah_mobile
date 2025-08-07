enum ProductTypeEnum {
  simple(
    key: 'Simple',
  ),
  variations(
    key: 'Variations',
  ),
  none(
    key: '',
  ),
  ;

  final String key;

  const ProductTypeEnum({
    required this.key,
  });

  static List<String> get variationsTypes => [
        variations.key,
      ];
}
