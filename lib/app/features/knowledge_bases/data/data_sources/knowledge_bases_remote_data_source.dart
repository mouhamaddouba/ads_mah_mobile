import 'package:ads_mah_mobile/app/core/data/remote_data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';

import '../models/remote/response/knowledge_bases_get_all_response_dto.dart';

abstract class KnowledgeBasesRemoteDataSource {
  Future<RemoteDataState<List<KnowledgeBasesGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String search,
  });
}

class KnowledgeBasesRemoteDataSourceImpl implements KnowledgeBasesRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  KnowledgeBasesRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<List<KnowledgeBasesGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String search,
  }) async {
    RemoteDataState<List<KnowledgeBasesGetAllResponseDto>>? dataState;

    await apiCaller.get(
      url: AppUrls.knowledgeBasesGetAll(
        pageSize: pageSize,
        pageNumber: pageNumber,
        withPaging: withPaging,
        search: search,
      ),
      token: '',
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<KnowledgeBasesGetAllResponseDto>(
          data,
          KnowledgeBasesGetAllResponseDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: networkResponse.dataList ?? [],
          pagedList: networkResponse.paging,
          key: networkResponse.key,
          message: networkResponse.message,
        );
      },
      onError: (String? key, String message) {
        throw ServerException(
          key: key,
          message: message,
        );
      },
    );

    return dataState;
  }
}
