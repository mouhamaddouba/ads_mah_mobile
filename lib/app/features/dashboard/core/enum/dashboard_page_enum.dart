enum DashboardPageEnum {
  home(
    key: 'Home',
  ),
  adsSearch(
    key: 'Search',
  ),
  favoriteAds(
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