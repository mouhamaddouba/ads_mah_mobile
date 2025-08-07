import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

import '../entities/review.dart';
import '../repositories/reviews_repository.dart';

class ReviewsUpsertUseCase extends UseCase<DataState<Unit>, Params> {
  final ReviewsRepository _repository;

  ReviewsUpsertUseCase({
    required ReviewsRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Unit>>> call(
    Params params,
  ) {
    return _repository.upsert(
      id: params.id,
      type: params.type,
      rating: params.rating,
      comment: params.comment,
      orderId: params.orderId,
      storeId: params.storeId,
      productId: params.productId,
      productVariationId: params.productVariationId,
      deliveryUserId: params.deliveryUserId,
    );
  }
}

class Params {
  final String? id;
  final String type;
  final double rating;
  final String? comment;
  final String orderId;
  final String? storeId;
  final String? productId;
  final String? productVariationId;
  final String? deliveryUserId;

  Params({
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
}
