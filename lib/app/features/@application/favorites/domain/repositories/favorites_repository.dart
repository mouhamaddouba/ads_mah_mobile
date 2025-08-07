import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import '../entities/favorite.dart';

abstract class FavoritesRepository {
  Future<Either<Failure, DataState<Unit>>> toggle({
    required String itemType,
    required String itemId,
    required String? notes,
  });
  
  Future<Either<Failure, DataState<List<Favorite>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? itemType,
  });
}
