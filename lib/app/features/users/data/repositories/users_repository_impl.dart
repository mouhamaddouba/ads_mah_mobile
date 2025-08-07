import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exception_mappers.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';
import 'package:ads_mah_mobile/app/features/users/domain/entities/mappers/user_mappers.dart';

import '../../domain/entities/user.dart';
import '../../domain/repositories/users_repository.dart';
import '../data_sources/users_local_data_source.dart';
import '../data_sources/users_remote_data_source.dart';
import '../models/remote/request/users_update_fcm_token_request_dto.dart';

class UsersRepositoryImpl implements UsersRepository {
  final UsersRemoteDataSource _remoteDataSource;
  final UsersLocalDataSource _localDataSource;

  UsersRepositoryImpl({
    required UsersRemoteDataSource remoteDataSource,
    required UsersLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  @override
  Future<Either<Failure, DataState<Unit>>> updateFcmToken({
    required String fcmToken,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.updateFcmToken(
        data: UsersUpdateFcmTokenRequestDto(
          fcmToken: fcmToken,
        ),
      );

      return Right(
        DataState.done(
          data: unit,
          key: remoteDataState!.key,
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
  Future<Either<Failure, DataState<List<User>>>> getAllItems({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required String? roles,
    required String? departmentsCodes,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        NoInternetConnectionFailure();
      }

      final remoteDataState = await _remoteDataSource.getAllItems(
        pageSize: pageSize,
        pageNumber: pageNumber,
        withPaging: withPaging,
        search: search,
        roles: roles,
        departmentsCodes: departmentsCodes,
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
