enum AdsSortTypeEnum {
  popular(
    key: 'popular',
  ),
  latest(
    key: 'newest',
  ),
  oldest(
    key: 'oldest',
  ),
  priceAscending(
    key: 'priceAsc',
  ),
  priceDescending(
    key: 'priceDesc',
  ),
  saveLatest(
    key: 'saveLatest',
  ),
  saveOldest(
    key: 'saveOldest',
  ),
  ;

  final String key;

  const AdsSortTypeEnum({
    required this.key,
  });
}