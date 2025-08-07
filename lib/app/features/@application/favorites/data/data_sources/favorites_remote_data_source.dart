import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/remote_data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';
import '../models/remote/request/favorites_toggle_request_dto.dart';
import '../models/remote/response/favorites_get_all_response_dto.dart';

abstract class FavoritesRemoteDataSource {
  Future<RemoteDataState<Unit>?> toggle({
    required FavoritesToggleRequestDto data,
  });

  Future<RemoteDataState<List<FavoritesGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? itemType,
  });
}

class FavoritesRemoteDataSourceImpl implements FavoritesRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  FavoritesRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<Unit>?> toggle({
    required FavoritesToggleRequestDto data,
  }) async {
    RemoteDataState<Unit>? dataState;

    await apiCaller.post(
      token: await authService.token,
      url: AppUrls.favoritesToggle(),
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<Unit>(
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
  Future<RemoteDataState<List<FavoritesGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? itemType,
  }) async {
    RemoteDataState<List<FavoritesGetAllResponseDto>>? dataState;

    await apiCaller.get(
      url: AppUrls.favoritesGetAll(
        pageSize: pageSize,
        pageNumber: pageNumber,
        withPaging: withPaging,
        itemType: itemType,
      ),
      token: await authService.token,
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<FavoritesGetAllResponseDto>(
          data,
          FavoritesGetAllResponseDto.fromJson,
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
