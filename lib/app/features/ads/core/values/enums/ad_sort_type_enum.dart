enum AdSortTypeEnum {
  latest,
  oldest,
  priceAscending,
  priceDescending,
  saveLatest(
    isFavoritedAdExclusive: true,
  ),
  saveOldest(
    isFavoritedAdExclusive: true,
  ),
  ;

  final bool isFavoritedAdExclusive;

  const AdSortTypeEnum({
    this.isFavoritedAdExclusive = false,
  });
}