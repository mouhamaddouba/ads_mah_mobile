import 'package:dartz/dartz.dart' hide Order;
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exception_mappers.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';
import 'package:ads_mah_mobile/app/features/addresses/domain/entities/mappers/addresses_mappers.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/remote/info/address_info_dto.dart';

import '../../domain/entities/address.dart';
import '../../domain/repositories/addresses_repository.dart';
import '../data_sources/addresses_remote_data_source.dart';
import '../models/remote/request/addresses_upsert_request_dto.dart';

class AddressesRepositoryImpl implements AddressesRepository {
  final AddressesRemoteDataSource _remoteDataSource;

  AddressesRepositoryImpl({
    required AddressesRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<Either<Failure, DataState<List<Address>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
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

  @override
  Future<Either<Failure, DataState<Address>>> get({
    required String id,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        NoInternetConnectionFailure();
      }

      final remoteDataState = await _remoteDataSource.get(
        id: id,
      );

      final domainData = remoteDataState!.data.toDomain;

      return Right(
        DataState.done(
          data: remoteDataState.data.toDomain,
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

  @override
  Future<Either<Failure, DataState<Unit>>> delete({
    required String id,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.delete(
        id: id,
      );

      return Right(
        DataState.done(
          data: unit,
          key: remoteDataState?.key ?? '',
          message: '',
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

  @override
  Future<Either<Failure, DataState<Address>>> upsert({
    required String id,
    required String? title,
    required double? locationLongitude,
    required double? locationLatitude,
    required String? streetName,
    required String? buildingName,
    required String? floor,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        NoInternetConnectionFailure();
      }

      final remoteDataState = await _remoteDataSource.upsert(
        data: AddressesUpsertRequestDto(
          id: id,
          addressInfo: AddressInfoDto(
            title: title,
            locationLongitude: locationLongitude,
            locationLatitude: locationLatitude,
            streetName: streetName,
            buildingName: buildingName,
            floor: floor,
          ),
        ),
      );

      final domainData = remoteDataState!.data.toDomain;

      return Right(
        DataState.done(
          data: domainData,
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
