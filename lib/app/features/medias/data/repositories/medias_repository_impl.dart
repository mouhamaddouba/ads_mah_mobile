import 'package:dartz/dartz.dart';
import 'package:dio/src/form_data.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exception_mappers.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_file_utils.dart';
import 'package:ads_mah_mobile/app/features/@base/data/repositories/base_repository_impl.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

import '../../domain/repositories/medias_repository.dart';
import '../data_sources/medias_local_data_source.dart';
import '../data_sources/medias_remote_data_source.dart';
import '../models/local/media_entity.dart';

class MediasRepositoryImpl extends BaseRepositoryImpl<MediaEntity> implements MediasRepository {
  final MediasRemoteDataSource _remoteDataSource;
  final MediasLocalDataSource _localDataSource;

  MediasRepositoryImpl({
    required MediasRemoteDataSource remoteDataSource,
    required MediasLocalDataSource localDataSource,
  })  : _localDataSource = localDataSource,
        _remoteDataSource = remoteDataSource,
        super(
          localDataSource: localDataSource,
        );

  @override
  Future<Either<Failure, DataState<Unit>>> deleteWithRelatedFile({
    required List<Media?> medias,
  }) async {
    try {
      for (var media in medias) {
        if (media == null) {
          return Right(
            DataState.done(
              data: unit,
              key: '',
              message: '',
            ),
          );
        }

        await _localDataSource.delete(
          id: media.id,
        );

        // TODO: Find correct path cause it is maybe included inside subject or other sub-directories
        await AppFileUtils.deleteFile(
          media.fullUrl,
        );
      }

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
  Future<Either<Failure, DataState<Media>>> upload({
    required FormData data,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.upload(
        data: data,
      );

      final remoteData = remoteDataState!.data;

      return Right(
        DataState.done(
          data: remoteData.toDomain,
          key: remoteDataState.key,
          message: remoteDataState.message,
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
