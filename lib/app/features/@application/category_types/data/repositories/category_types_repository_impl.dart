import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exception_mappers.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';

import '../../domain/entities/category_type.dart';
import '../../domain/entities/mappers/category_type_mappers.dart';
import '../../domain/repositories/category_types_repository.dart';
import '../data_sources/category_types_remote_data_source.dart';

class CategoryTypesRepositoryImpl implements CategoryTypesRepository {
  final CategoryTypesRemoteDataSource _remoteDataSource;

  CategoryTypesRepositoryImpl({
    required CategoryTypesRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<Either<Failure, DataState<List<CategoryType>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required bool? isPrimary,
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
        isPrimary: isPrimary,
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
