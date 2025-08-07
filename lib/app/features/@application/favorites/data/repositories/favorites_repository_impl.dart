import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exception_mappers.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';
import 'package:ads_mah_mobile/app/features/@application/favorites/data/models/remote/request/favorites_toggle_request_dto.dart';

import '../../domain/entities/favorite.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../data_sources/favorites_remote_data_source.dart';
import '../../domain/entities/mappers/favorite_mappers.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesRemoteDataSource _remoteDataSource;

  FavoritesRepositoryImpl({
    required FavoritesRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<Either<Failure, DataState<Unit>>> toggle({
    required String itemType,
    required String itemId,
    required String? notes,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        NoInternetConnectionFailure();
      }

      final remoteDataState = await _remoteDataSource.toggle(
        data: FavoritesToggleRequestDto(
          itemType: itemType,
          itemId: itemId,
          notes: notes,
        ),
      );

      final domainData = remoteDataState!.data;

      return Right(
        DataState.done(
          data: unit,
          paging: remoteDataState.pagedList,
          key: '',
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

  @override
  Future<Either<Failure, DataState<List<Favorite>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? itemType,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        NoInternetConnectionFailure();
      }

      final remoteDataState = await _remoteDataSource.getAll(
        pageSize: pageSize,
        pageNumber: pageNumber,
        withPaging: withPaging,
        itemType: itemType,
      );

      final domainDataList = remoteDataState!.data.toDomainList;

      return Right(
        DataState.done(
          data: domainDataList,
          paging: remoteDataState.pagedList,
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
