import 'package:ads_mah_mobile/app/core/data/remote_data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';
import 'package:ads_mah_mobile/app/features/settings/data/models/remote/response/settings_general_response_dto.dart';

abstract class SettingsRemoteDataSource {
  Future<RemoteDataState<SettingsGeneralResponseDto>?> general();
}

class SettingsRemoteDataSourceImpl implements SettingsRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  SettingsRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<SettingsGeneralResponseDto>?> general() async {
    RemoteDataState<SettingsGeneralResponseDto>? dataState;

    await apiCaller.get(
      token: '', // await authService.token,
      url: AppUrls.settingsGeneral(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<SettingsGeneralResponseDto>(
          data,
          SettingsGeneralResponseDto.fromJson,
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
