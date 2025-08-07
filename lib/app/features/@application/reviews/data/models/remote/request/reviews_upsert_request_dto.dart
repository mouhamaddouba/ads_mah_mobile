class ReviewsUpsertRequestDto {
  final String? id;
  final String type;
  final double rating;
  final String? comment;
  final String orderId;
  final String? storeId;
  final String? productId;
  final String? productVariationId;
  final String? deliveryUserId;

  ReviewsUpsertRequestDto({
    required this.id,
    required this.type,
    required this.rating,
    required this.comment,
    required this.orderId,
    required this.storeId,
    required this.productId,
    required this.productVariationId,
    required this.deliveryUserId,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'type': type,
        'rating': rating,
        'comment': comment,
        'orderId': orderId,
        'storeId': storeId,
        'productId': productId,
        'productVariationId': productVariationId,
        'deliveryUserId': deliveryUserId,
      };
}
