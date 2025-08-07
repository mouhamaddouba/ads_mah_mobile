import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';
import 'package:ads_mah_mobile/app/features/users/domain/entities/mappers/users_item_mappers.dart';
import 'package:ads_mah_mobile/app/features/users/domain/entities/users_item.dart';

import '../../../data/models/remote/response/reviews_get_all_response_dto.dart';
import '../../../data/models/remote/response/reviews_get_response_dto.dart';
import '../../../data/models/remote/response/reviews_upsert_response_dto.dart';
import '../review.dart';

extension ReviewsGetResponseDtoExtensions on ReviewsGetResponseDto {
  Review get toDomain => Review(
        id: id,
        type: type,
        rating: rating,
        createdAt: createdAt,
        comment: comment,
        orderId: '',
        storeId: storeId,
        productId: productId,
        productVariationId: productVariationId,
        deliveryUserId: deliveryUserId,
        user: user?.toDomain,
      );
}

extension ReviewsGetAllResponseDtoExtensions on ReviewsGetAllResponseDto {
  Review get toDomain => Review(
        id: id,
        type: type,
        rating: rating,
        createdAt: createdAt,
        comment: comment,
        orderId: orderId,
        storeId: storeId,
        productId: productId,
        productVariationId: productVariationId,
        deliveryUserId: deliveryUserId,
        user: user.toDomain,
      );
}

extension ListReviewsGetResponseDtoExtensions on List<ReviewsGetResponseDto> {
  List<Review> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}

extension ListReviewsGetAllResponseDtoExtensions on List<ReviewsGetAllResponseDto> {
  List<Review> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}
