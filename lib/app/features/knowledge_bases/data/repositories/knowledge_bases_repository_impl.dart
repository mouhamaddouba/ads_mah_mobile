import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exception_mappers.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';
import 'package:ads_mah_mobile/app/features/knowledge_bases/domain/entities/mappers/knowledge_base_mappers.dart';

import '../../domain/entities/knowledge_base.dart';
import '../../domain/repositories/knowledge_bases_repository.dart';
import '../data_sources/knowledge_bases_remote_data_source.dart';

class KnowledgeBasesRepositoryImpl implements KnowledgeBasesRepository {
  final KnowledgeBasesRemoteDataSource _remoteDataSource;

  KnowledgeBasesRepositoryImpl({
    required KnowledgeBasesRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<Either<Failure, DataState<List<KnowledgeBase>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String search,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.getAll(
        pageSize: pageSize,
        pageNumber: pageNumber,
        withPaging: withPaging,
        search: search,
      );

      return Right(
        DataState.done(
          data: remoteDataState!.data.toDomainList,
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
