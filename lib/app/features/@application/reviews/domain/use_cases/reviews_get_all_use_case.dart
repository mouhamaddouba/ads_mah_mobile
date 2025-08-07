import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/review.dart';
import '../repositories/reviews_repository.dart';

class ReviewsGetAllUseCase extends UseCase<DataState<List<Review>>, Params> {
  final ReviewsRepository _repository;

  ReviewsGetAllUseCase({
    required ReviewsRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<List<Review>>>> call(
    Params params,
  ) {
    return _repository.getAll(
      pageSize: params.pageSize,
      pageNumber: params.pageNumber,
      withPaging: params.withPaging,
      type: params.type,
      orderId: params.orderId,
      storeId: params.storeId,
      productId: params.productId,
      productVariationId: params.productVariationId,
      deliveryUserId: params.deliveryUserId,
      onlyMine: params.onlyMine,
    );
  }
}

class Params {
  final int pageSize;
  final int pageNumber;
  final bool withPaging;
  final String type;
  final String? orderId;
  final String? storeId;
  final String? productId;
  final String? productVariationId;
  final String? deliveryUserId;
  final bool onlyMine;

  Params({
    required this.pageSize,
    required this.pageNumber,
    required this.withPaging,
    required this.type,
    required this.orderId,
    required this.storeId,
    required this.productId,
    required this.productVariationId,
    required this.deliveryUserId,
    required this.onlyMine,
  });
}
