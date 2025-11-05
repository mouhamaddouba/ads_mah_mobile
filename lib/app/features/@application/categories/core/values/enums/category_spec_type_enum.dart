enum CategorySpecTypeEnum {
  selectable(
    key: 'selectable',
  ),
  multiple(
    key: 'multiple',
  ),
  quantative(
    key: 'quantitative', // Its wrong like that from api
  ),
  ;

  final String key;

  const CategorySpecTypeEnum({
    required this.key,
  });
}