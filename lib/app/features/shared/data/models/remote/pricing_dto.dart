class PricingDto {
  final int price;
  final bool isFree;
  final bool availableWithParent;

  PricingDto({
    required this.price,
    required this.isFree,
    required this.availableWithParent,
  });

  factory PricingDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      PricingDto(
        price: json['price'],
        isFree: json['isFree'],
        availableWithParent: json['availableWithParent'],
      );
}
