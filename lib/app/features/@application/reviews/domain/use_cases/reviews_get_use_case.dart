import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/review.dart';
import '../repositories/reviews_repository.dart';

class ReviewsGetUseCase extends UseCase<DataState<Review>, Params> {
  final ReviewsRepository _repository;

  ReviewsGetUseCase({
    required ReviewsRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Review>>> call(
    Params params,
  ) {
    return _repository.get(
      id: params.id,
    );
  }
}

class Params {
  final String id;

  Params({
    required this.id,
  });
}

