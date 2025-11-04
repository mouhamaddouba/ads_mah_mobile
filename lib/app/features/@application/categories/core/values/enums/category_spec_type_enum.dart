enum CategorySpecTypeEnum {
  selectable(
    key: 'selectable',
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