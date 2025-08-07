import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exception_mappers.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';
import 'package:ads_mah_mobile/app/features/@application/products/domain/entities/mappers/product_mappers.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/products_repository.dart';
import '../data_sources/products_remote_data_source.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsRemoteDataSource _remoteDataSource;

  ProductsRepositoryImpl({
    required ProductsRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<Either<Failure, DataState<Product>>> get({
    required String id,
    required String? storeId,
    required String? storeBranchId,
    required bool includeStore,
    required bool shouldCalcDeliveryInfo,
    required double? longitude,
    required double? latitude,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        NoInternetConnectionFailure();
      }

      final remoteDataState = await _remoteDataSource.get(
        id: id,
        storeId: storeId,
        storeBranchId: storeBranchId,
        includeStore: includeStore,
        shouldCalcDeliveryInfo: shouldCalcDeliveryInfo,
        longitude: longitude,
        latitude: latitude,
      );

      return Right(
        DataState.done(
          data: remoteDataState!.data.toDomain,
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
  Future<Either<Failure, DataState<List<Product>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required bool includeStore,
    required bool shouldCalcDeliveryInfo,
    required String? storeId,
    required String? storeBranchId,
    required bool onlyWithoutStore,
    required String? categoriesIds,
    required double? longitude,
    required double? latitude,
    required bool? isFavorite,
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
        search: search,
        includeStore: includeStore,
        shouldCalcDeliveryInfo: shouldCalcDeliveryInfo,
        storeId: storeId,
        storeBranchId: storeBranchId,
        onlyWithoutStore: onlyWithoutStore,
        categoriesIds: categoriesIds,
        longitude: longitude,
        latitude: latitude,
        isFavorite: isFavorite,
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
