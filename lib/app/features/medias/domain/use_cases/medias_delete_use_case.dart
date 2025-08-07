import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

import '../repositories/medias_repository.dart';

class MediasDeleteUseCase extends UseCase<DataState<Unit>, Params> {
  final MediasRepository _repository;

  MediasDeleteUseCase({
    required MediasRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Unit>>> call(
    Params params,
  ) async {
    Failure? useCaseFailure;
    DataState<Unit>? useCaseDataState;

    final result = await _repository.deleteWithRelatedFile(
      medias: params.medias,
    );

    await result.fold(
      (Failure failure) {
        useCaseFailure = failure;
      },
      (DataState<Unit> dataState) async {},
    );

    if (useCaseFailure != null) {
      return Left(
        useCaseFailure!,
      );
    }

    return Right(
      useCaseDataState!,
    );
  }
}

class Params {
  final List<Media?> medias;

  Params({
    required this.medias,
  });
}
