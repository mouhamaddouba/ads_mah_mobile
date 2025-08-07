class DeliveryInfoDto {
  final double distance;
  final double deliveryTime;
  final double deliveryCost;

  DeliveryInfoDto({
    required this.distance,
    required this.deliveryTime,
    required this.deliveryCost,
  });

  factory DeliveryInfoDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      DeliveryInfoDto(
        distance: double.parse(
          (json['distance'] ?? 0.0).toString(),
        ),
        deliveryTime: double.parse(
          (json['deliveryTime'] ?? 0.0).toString(),
        ),
        deliveryCost: double.parse(
          (json['deliveryCost'] ?? 0.0).toString(),
        ),
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'distance': distance,
        'deliveryTime': deliveryTime,
        'deliveryCost': deliveryCost,
      };

  factory DeliveryInfoDto.defaultObj() => DeliveryInfoDto(
        distance: 0.0,
        deliveryTime: 0.0,
        deliveryCost: 0.0,
      );
}
