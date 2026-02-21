class AdBoostModel {
  final String svgPath;
  final String title;
  final String description;
  final String priceText;
  final double priceValue;
  final String durationText;
  final String apiType;
  final String? badgeText;

  const AdBoostModel({
    required this.svgPath,
    required this.title,
    required this.description,
    required this.priceText,
    required this.priceValue,
    required this.durationText,
    required this.apiType,
    this.badgeText,
  });

  @override
  bool operator ==(Object other) => identical(this, other) || other is AdBoostModel && runtimeType == other.runtimeType && apiType == other.apiType;

  @override
  int get hashCode => apiType.hashCode;
}
