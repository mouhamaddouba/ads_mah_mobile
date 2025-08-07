import 'package:ads_mah_mobile/app/features/users/domain/entities/users_item.dart';

class Review {
  final String id;
  final String type;
  final double rating;
  final DateTime createdAt;
  final String? comment;
  final String orderId;
  final String? storeId;
  final String? productId;
  final String? productVariationId;
  final String? deliveryUserId;
  final UsersItem? user;

  Review({
    required this.id,
    required this.type,
    required this.rating,
    required this.createdAt,
    required this.comment,
    required this.orderId,
    required this.storeId,
    required this.productId,
    required this.productVariationId,
    required this.deliveryUserId,
    required this.user,
  });

  factory Review.defaultObj() => Review(
        id: '',
        type: '',
        rating: 0.0,
        createdAt: DateTime.now(),
        comment: null,
        orderId: '',
        storeId: null,
        productId: null,
        productVariationId: null,
        deliveryUserId: null,
        user: UsersItem.defaultObj(),
      );

  Review copyWith({
    String? id,
    String? type,
    double? rating,
    DateTime? createdAt,
    String? comment,
    String? orderId,
    String? storeId,
    String? productId,
    String? productVariationId,
    String? deliveryUserId,
    UsersItem? user,
  }) =>
      Review(
        id: id ?? this.id,
        type: type ?? this.type,
        rating: rating ?? this.rating,
        createdAt: createdAt ?? this.createdAt,
        comment: comment ?? this.comment,
        orderId: orderId ?? this.orderId,
        storeId: storeId ?? this.storeId,
        productId: productId ?? this.productId,
        productVariationId: productVariationId ?? this.productVariationId,
        deliveryUserId: deliveryUserId ?? this.deliveryUserId,
        user: user ?? this.user,
      );
}
