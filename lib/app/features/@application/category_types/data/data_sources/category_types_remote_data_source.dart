import 'package:ads_mah_mobile/app/core/data/remote_data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';

import '../models/remote/response/category_types_get_all_response_dto.dart';

abstract class CategoryTypesRemoteDataSource {
  Future<RemoteDataState<List<CategoryTypesGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required bool? isPrimary,
  });
}

class CategoryTypesRemoteDataSourceImpl implements CategoryTypesRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  CategoryTypesRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<List<CategoryTypesGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required bool? isPrimary,
  }) async {
    RemoteDataState<List<CategoryTypesGetAllResponseDto>>? dataState;

    await apiCaller.get(
      url: AppUrls.categoryTypesGetAll(
        pageSize: pageSize,
        pageNumber: pageNumber,
        withPaging: withPaging,
        search: search,
        isPrimary: isPrimary,
      ),
      token: await authService.token,
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<CategoryTypesGetAllResponseDto>(
          data,
          CategoryTypesGetAllResponseDto.fromJson,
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
      onError: (
        String? key,
        String message,
      ) {
        throw ServerException(
          key: key,
          message: message,
        );
      },
    );

    return dataState;
  }
}
