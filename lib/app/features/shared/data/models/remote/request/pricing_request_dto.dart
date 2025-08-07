class PricingRequestDto {
  final int price;
  final bool isFree;
  final bool availableWithParent;

  PricingRequestDto({
    required this.price,
    required this.isFree,
    required this.availableWithParent,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'price': price,
        'isFree': isFree,
        'availableWithParent': availableWithParent,
      };
}
