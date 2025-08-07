import 'package:dio/dio.dart';
import 'package:ads_mah_mobile/app/core/data/remote_data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';
import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';

abstract class MediasRemoteDataSource {
  Future<RemoteDataState<MediaDto>?> upload({
    required FormData data,
  });
}

class MediasRemoteDataSourceImpl implements MediasRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  MediasRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<MediaDto>?> upload({
    required FormData data,
  }) async {
    RemoteDataState<MediaDto>? dataState;

    await apiCaller.uploadFile(
      token: await authService.token,
      url: AppUrls.register,
      data: data,
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<MediaDto>(
          data,
          MediaDto.fromJson,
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
