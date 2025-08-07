import 'package:ads_mah_mobile/app/core/data/remote_data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';

import '../models/remote/response/categories_get_all_response_dto.dart';

abstract class CategoriesRemoteDataSource {
  Future<RemoteDataState<List<CategoriesGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? categoryTypeId,
    required String? parentId,
    required String? storeId,
    required String? search,
    required bool? isFavorite,
  });
}

class CategoriesRemoteDataSourceImpl implements CategoriesRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  CategoriesRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<List<CategoriesGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? categoryTypeId,
    required String? parentId,
    required String? storeId,
    required String? search,
    required bool? isFavorite,
  }) async {
    RemoteDataState<List<CategoriesGetAllResponseDto>>? dataState;

    await apiCaller.get(
      url: AppUrls.categoriesGetAll(
        pageSize: pageSize,
        pageNumber: pageNumber,
        withPaging: withPaging,
        categoryTypeId: categoryTypeId,
        parentId: parentId,
        storeId: storeId,
        search: search,
        isFavorite: isFavorite,
      ),
      token: await authService.token,
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<CategoriesGetAllResponseDto>(
          data,
          CategoriesGetAllResponseDto.fromJson,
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
