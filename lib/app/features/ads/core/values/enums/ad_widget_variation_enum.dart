enum AdWidgetVariationEnum {
  horizontal(
    isVertical: false,
  ),
  vertical(
    isVertical: true,
  ),
  manage(
    isVertical: true,
  ),
  ;

  final bool isVertical;

  const AdWidgetVariationEnum({
    required this.isVertical,
  });
}