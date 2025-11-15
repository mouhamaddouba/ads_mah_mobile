import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exception_mappers.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';

import '../../../../categories/domain/entities/category.dart';
import '../../domain/entities/mappers/category_mappers.dart';
import '../../domain/repositories/categories_repository.dart';
import '../data_sources/categories_remote_data_source.dart';

class CategoriesRepositoryImpl implements CategoriesRepository {
  final CategoriesRemoteDataSource _remoteDataSource;

  CategoriesRepositoryImpl({
    required CategoriesRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<Either<Failure, DataState<List<Category>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? categoryTypeId,
    required String? parentId,
    required String? storeId,
    required String? search,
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
        categoryTypeId: categoryTypeId,
        parentId: parentId,
        storeId: storeId,
        search: search,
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