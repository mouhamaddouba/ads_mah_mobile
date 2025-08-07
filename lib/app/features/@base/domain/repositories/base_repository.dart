import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';

abstract class BaseRepository<TBaseEntity> {
  Future<Either<Failure, DataState<Unit>>> saveAll({
    required List<TBaseEntity> dataList,
  });

  Future<Either<Failure, DataState<Unit>>> delete({
    required String id,
  });
}
