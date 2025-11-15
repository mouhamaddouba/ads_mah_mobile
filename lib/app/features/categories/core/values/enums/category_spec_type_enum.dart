enum CategorySpecTypeEnum {
  selectable(
    key: 'selectable',
  ),
  multiple(
    key: 'multiple',
  ),
  quantitative(
    key: 'quantitative',
  ),
  ;

  final String key;

  const CategorySpecTypeEnum({
    required this.key,
  });
}