enum DashboardPageEnum {
  home(
    key: 'Home',
  ),
  products(
    key: 'Products',
  ),
  favorites(
    key: 'Favorites',
  ),
  settings(
    key: 'Settings',
  ),
  ;

  final String key;

  const DashboardPageEnum({
    required this.key,
  });
}
