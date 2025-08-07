import 'package:ads_mah_mobile/app/core/data/remote_data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';

import '../models/remote/response/notifications_get_all_response_dto.dart';
import '../models/remote/response/notifications_get_response_dto.dart';

abstract class NotificationsRemoteDataSource {
  Future<RemoteDataState<List<NotificationsGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String search,
    required bool withDeleted,
    required String topic,
    required String type,
  });

  Future<RemoteDataState<NotificationsGetResponseDto>?> get({
    required String id,
  });
}

class NotificationsRemoteDataSourceImpl implements NotificationsRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  NotificationsRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<List<NotificationsGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String search,
    required bool withDeleted,
    required String topic,
    required String type,
  }) async {
    RemoteDataState<List<NotificationsGetAllResponseDto>>? dataState;

    await apiCaller.get(
      url: AppUrls.notificationsGetAll(
        pageSize: pageSize,
        pageNumber: pageNumber,
        withPaging: withPaging,
        search: search,
        withDeleted: withDeleted,
        topic: topic,
        type: type,
      ),
      token: await authService.token,
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<NotificationsGetAllResponseDto>(
          data,
          NotificationsGetAllResponseDto.fromJson,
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
  Future<RemoteDataState<NotificationsGetResponseDto>?> get({
    required String id,
  }) async {
    RemoteDataState<NotificationsGetResponseDto>? dataState;

    await apiCaller.get(
      token: await authService.token,
      url: AppUrls.notificationsGet(
        id: id,
      ),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<NotificationsGetResponseDto>(
          data,
          NotificationsGetResponseDto.fromJson,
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
