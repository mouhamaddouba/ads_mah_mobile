import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exception_mappers.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/features/@base/interfaces/has_subject_id_entity.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

import '../../domain/repositories/item_with_subject_repository.dart';
import '../data_sources/items_local_data_source.dart';
import 'base_repository_impl.dart';

class ItemWithSubjectRepositoryImpl<TEntity extends HasSubjectIdEntity> extends BaseRepositoryImpl<TEntity>
    implements ItemWithSubjectRepository<TEntity> {
  final ItemLocalDataSource<TEntity> _localDataSource;

  ItemWithSubjectRepositoryImpl({
    required ItemLocalDataSource<TEntity> localDataSource,
  })  : _localDataSource = localDataSource,
        super(
          localDataSource: localDataSource,
        );

  @override
  Future<Either<Failure, DataState<Unit>>> deleteBySubjectIdWithRelatedMedias({
    required String subjectId,
  }) async {
    try {
      final items = await _localDataSource.getItemsBySubjectId(
        subjectId: subjectId,
      );

      final ids = items
          .map(
            (element) => element.id,
          )
          .toList();

      await _localDataSource.deleteByIdsWithRelatedMedias(
        ids: ids,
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
  Future<Either<Failure, DataState<Unit>>> deleteByIds({
    required List<String> ids,
  }) async {
    try {
      await _localDataSource.deleteByIdsWithRelatedMedias(
        ids: ids,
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
  Future<List<Media>?> getRelatedImagesMedias({
    required String subjectId,
  }) async {
    try {
      final medias = await _localDataSource.getRelatedImagesMedias(
        subjectId: subjectId,
      );

      return medias.toDomainList;
    } on LocalException catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );
    } on ServerException catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );
    } catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );
    }

    return null;
  }
}
