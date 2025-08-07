import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';
import '../repositories/favorites_repository.dart';

class FavoritesToggleUseCase extends UseCase<DataState<Unit>, Params> {
  final FavoritesRepository _repository;

  FavoritesToggleUseCase({
    required FavoritesRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Unit>>> call(
    Params params,
  ) {
    return _repository.toggle(
      itemType: params.itemType,
      itemId: params.itemId,
      notes: params.notes,
    );
  }
}

class Params {
  final String itemType;
  final String itemId;
  final String? notes;

  Params({
    required this.itemType,
    required this.itemId,
    required this.notes,
  });
}
