import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/favorite.dart';
import '../repositories/favorites_repository.dart';

class FavoritesGetAllUseCase extends UseCase<DataState<List<Favorite>>, Params> {
  final FavoritesRepository _repository;

  FavoritesGetAllUseCase({
    required FavoritesRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<List<Favorite>>>> call(
    Params params,
  ) {
    return _repository.getAll(
      pageSize: params.pageSize,
      pageNumber: params.pageNumber,
      withPaging: params.withPaging,
      itemType: params.itemType,
    );
  }
}

class Params {
  final int pageSize;
  final int pageNumber;
  final bool withPaging;
  final String? itemType;

  Params({
    required this.pageSize,
    required this.pageNumber,
    required this.withPaging,
    required this.itemType,
  });
}
