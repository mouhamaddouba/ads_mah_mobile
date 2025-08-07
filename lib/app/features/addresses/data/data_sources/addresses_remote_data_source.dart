import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/remote_data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';

import '../models/remote/request/addresses_upsert_request_dto.dart';
import '../models/remote/response/addresses_get_all_response_dto.dart';
import '../models/remote/response/addresses_get_response_dto.dart';
import '../models/remote/response/addresses_upsert_response_dto.dart';

abstract class AddressesRemoteDataSource {
  Future<RemoteDataState<List<AddressesGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
  });

  Future<RemoteDataState<AddressesGetResponseDto>?> get({
    required String id,
  });

  Future<RemoteDataState<Unit>?> delete({
    required String id,
  });

  Future<RemoteDataState<AddressesUpsertResponseDto>?> upsert({
    required AddressesUpsertRequestDto data,
  });
}

class AddressesRemoteDataSourceImpl implements AddressesRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  AddressesRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<List<AddressesGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
  }) async {
    RemoteDataState<List<AddressesGetAllResponseDto>>? dataState;

    await apiCaller.get(
      url: AppUrls.addressesGetAll(
        pageSize: pageSize,
        pageNumber: pageNumber,
        withPaging: withPaging,
      ),
      token: await authService.token,
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<AddressesGetAllResponseDto>(
          data,
          AddressesGetAllResponseDto.fromJson,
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

  @override
  Future<RemoteDataState<AddressesGetResponseDto>?> get({
    required String id,
  }) async {
    RemoteDataState<AddressesGetResponseDto>? dataState;

    await apiCaller.get(
      token: await authService.token,
      url: AppUrls.addressGet(
        id: id,
      ),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<AddressesGetResponseDto>(
          data,
          AddressesGetResponseDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: networkResponse.data!,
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

  @override
  Future<RemoteDataState<Unit>?> delete({required String id}) async {
    RemoteDataState<Unit>? dataState;

    await apiCaller.delete(
      token: await authService.token,
      url: AppUrls.addressDelete(
        id: id,
      ),
      data: {},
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
  Future<RemoteDataState<AddressesUpsertResponseDto>?> upsert({
    required AddressesUpsertRequestDto data,
  }) async {
    RemoteDataState<AddressesUpsertResponseDto>? dataState;

    await apiCaller.post(
      token: await authService.token,
      url: AppUrls.addressUpsert(),
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<AddressesUpsertResponseDto>(
          data,
          AddressesUpsertResponseDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: networkResponse.data!,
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
