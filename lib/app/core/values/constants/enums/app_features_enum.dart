enum AppFeaturesEnum {
  favorites(
    name: 'favorites',
  ),
  tags(
    name: 'tags',
  ),
  subject(
    name: 'subject',
  ),
  ;

  final String name;

  const AppFeaturesEnum({
    required this.name,
  });
}
