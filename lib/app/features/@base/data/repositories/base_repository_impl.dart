import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exception_mappers.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/local_db/app_local_data_source.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/base_entity.dart';

import '../../domain/repositories/base_repository.dart';

class BaseRepositoryImpl<TBaseEntity extends BaseEntity> implements BaseRepository<TBaseEntity> {
  final AppLocalDataSource<TBaseEntity> _localDataSource;

  BaseRepositoryImpl({
    required AppLocalDataSource<TBaseEntity> localDataSource,
  }) : _localDataSource = localDataSource;

  @override
  Future<Either<Failure, DataState<Unit>>> saveAll({
    required List<TBaseEntity> dataList,
  }) async {
    try {
      await _localDataSource.saveAll(
        dataList: dataList,
      );

      return Right(
        DataState.done(
          data: unit,
          key: '',
          message: '',
        ),
      );
    } on LocalException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } on ServerException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );

      return Left(
        Failure(
          message: exception.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, DataState<Unit>>> delete({
    required String id,
  }) async {
    try {
      await _localDataSource.delete(
        id: id,
      );

      return Right(
        DataState.done(
          data: unit,
          key: '',
          message: '',
        ),
      );
    } on LocalException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } on ServerException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );

      return Left(
        Failure(
          message: exception.toString(),
        ),
      );
    }
  }
}
