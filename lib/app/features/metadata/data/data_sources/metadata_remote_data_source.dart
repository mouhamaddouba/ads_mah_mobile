import 'package:ads_mah_mobile/app/core/data/remote_data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';

import '../models/remote/response/metadata_response_dto.dart';

abstract class MetadataRemoteDataSource {
  Future<RemoteDataState<MetadataResponseDto>?> get();
}

class MetadataRemoteDataSourceImpl implements MetadataRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  MetadataRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<MetadataResponseDto>?> get() async {
    RemoteDataState<MetadataResponseDto>? dataState;

    await apiCaller.get(
      url: AppUrls.supportInformation,
      token: await authService.token,
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<MetadataResponseDto>(
          data,
          MetadataResponseDto.fromJson,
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
