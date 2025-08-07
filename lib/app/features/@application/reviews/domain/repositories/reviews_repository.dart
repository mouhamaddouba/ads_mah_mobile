import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';

import '../entities/review.dart';
import '../entities/reviews_delete.dart';

abstract class ReviewsRepository {
  Future<Either<Failure, DataState<Unit>>> upsert({
    required String? id,
    required String type,
    required double rating,
    required String? comment,
    required String orderId,
    required String? storeId,
    required String? productId,
    required String? productVariationId,
    required String? deliveryUserId,
  });

  Future<Either<Failure, DataState<ReviewsDelete>>> delete({
    required String id,
  });

  Future<Either<Failure, DataState<Review>>> get({
    required String id,
  });

  Future<Either<Failure, DataState<List<Review>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String type,
    required String? orderId,
    required String? storeId,
    required String? productId,
    required String? productVariationId,
    required String? deliveryUserId,
    required bool onlyMine,
  });
}
