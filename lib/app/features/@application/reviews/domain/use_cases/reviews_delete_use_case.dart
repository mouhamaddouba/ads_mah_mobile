import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/reviews_delete.dart';
import '../repositories/reviews_repository.dart';

class ReviewsDeleteUseCase extends UseCase<DataState<ReviewsDelete>, Params> {
  final ReviewsRepository _repository;

  ReviewsDeleteUseCase({
    required ReviewsRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<ReviewsDelete>>> call(
    Params params,
  ) {
    return _repository.delete(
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
