

enum FieldTypeEnum {
  dropdown(
    key: 'Dropdown',
  ),
  numeric(
    key: 'Numeric',
  ),
  text(
    key: 'Text',
  ),
  none(
    key: '',
  ),
  ;

  final String key;

  const FieldTypeEnum({
    required this.key,
  });

  static List<String> get multiple => [
        dropdown.key,
      ];
}
