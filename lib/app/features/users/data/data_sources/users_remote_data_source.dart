import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/remote_data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';
import 'package:ads_mah_mobile/app/features/users/data/models/remote/request/users_update_fcm_token_request_dto.dart';

import '../models/remote/response/users_get_all_items_response_dto.dart';

abstract class UsersRemoteDataSource {
  Future<RemoteDataState<Unit>?> updateFcmToken({
    required UsersUpdateFcmTokenRequestDto data,
  });

  Future<RemoteDataState<List<UsersGetAllItemsResponseDto>>?> getAllItems({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required String? roles,
    required String? departmentsCodes,
  });
}

class UsersRemoteDataSourceImpl implements UsersRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  UsersRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<Unit>?> updateFcmToken({
    required UsersUpdateFcmTokenRequestDto data,
  }) async {
    RemoteDataState<Unit>? dataState;

    await apiCaller.post(
      token: await authService.token,
      url: AppUrls.usersUpdateFcmToken,
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson(
          data,
          null,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: unit,
          pagedList: null,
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

  @override
  Future<RemoteDataState<List<UsersGetAllItemsResponseDto>>?> getAllItems({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required String? roles,
    required String? departmentsCodes,
  }) async {
    RemoteDataState<List<UsersGetAllItemsResponseDto>>? dataState;

    await apiCaller.get(
      url: AppUrls.usersGetAllItems(
        pageSize: pageSize,
        pageNumber: pageNumber,
        withPaging: withPaging,
        search: search,
        roles: roles,
        departmentsCodes: departmentsCodes,
      ),
      token: await authService.token,
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<UsersGetAllItemsResponseDto>(
          data,
          UsersGetAllItemsResponseDto.fromJson,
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
