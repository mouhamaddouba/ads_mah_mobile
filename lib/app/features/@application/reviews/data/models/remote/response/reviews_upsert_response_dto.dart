import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/users/data/models/remote/users_item_dto.dart';

class ReviewsUpsertResponseDto {
  final String id;
  final String type;
  final double rating;
  final String? comment;
  final DateTime? createdAt;
  final String? orderId;
  final String? storeId;
  final String? productId;
  final String? productVariationId;
  final String? deliveryUserId;
  final UsersItemDto? user;

  ReviewsUpsertResponseDto({
    required this.id,
    required this.type,
    required this.rating,
    required this.comment,
    required this.createdAt,
    required this.orderId,
    required this.storeId,
    required this.productId,
    required this.productVariationId,
    required this.deliveryUserId,
    required this.user,
  });

  factory ReviewsUpsertResponseDto.fromJson(Map<String, dynamic> json) => ReviewsUpsertResponseDto(
        id: json['id'],
        type: json['type'] ?? '',
        rating: json['rating'] == null
            ? 0.0
            : double.parse(
                json['rating'].toString(),
              ),
        comment: json['comment'],
        createdAt: json['createdAt'] == null ? null : (json['createdAt'] as String).parseToDateTime!,
        orderId: json['orderId'],
        storeId: json['storeId'],
        productId: json['productId'],
        productVariationId: json['productVariationId'],
        deliveryUserId: json['deliveryUserId'],
        user: json['user'] == null
            ? null
            : UsersItemDto.fromJson(
                json['user'],
              ),
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'type': type,
        'rating': rating,
        'comment': comment,
        'createdAt': createdAt?.toIso8601String(),
        'orderId': orderId,
        'storeId': storeId,
        'productId': productId,
        'productVariationId': productVariationId,
        'deliveryUserId': deliveryUserId,
        'user': user?.toJson(),
      };
}
