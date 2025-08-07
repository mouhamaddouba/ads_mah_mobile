import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/remote_data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';

import '../models/remote/auth_info_dto.dart';
import '../models/remote/request/auth_info_change_email_request_dto.dart';
import '../models/remote/request/auth_info_change_password_request_dto.dart';
import '../models/remote/request/auth_info_change_phone_number_request_dto.dart';
import '../models/remote/request/auth_info_confirm_new_email_request_dto.dart';
import '../models/remote/request/auth_info_confirm_new_phone_number_request_dto.dart';
import '../models/remote/request/auth_info_update_request_dto.dart';
import '../models/remote/response/auth_info_profile_response_dto.dart';

abstract class AuthInfoRemoteDataSource {
  Future<RemoteDataState<AuthInfoProfileResponseDto>?> profile();

  Future<RemoteDataState<AuthInfoDto>?> changePassword({
    required AuthInfoChangePasswordRequestDto data,
  });

  Future<RemoteDataState<AuthInfoDto>?> update({
    required AuthInfoUpdateRequestDto data,
  });

  Future<RemoteDataState<Unit>?> changePhoneNumber({
    required AuthInfoChangePhoneNumberRequestDto data,
  });

  Future<RemoteDataState<AuthInfoDto>?> confirmNewPhoneNumber({
    required AuthInfoConfirmNewPhoneNumberRequestDto data,
  });

  Future<RemoteDataState<Unit>?> changeEmail({
    required AuthInfoChangeEmailRequestDto data,
  });

  Future<RemoteDataState<AuthInfoDto>?> confirmNewEmail({
    required AuthInfoConfirmNewEmailRequestDto data,
  });

  Future<RemoteDataState<Unit>?> logout();
}

class AuthInfoRemoteDataSourceImpl implements AuthInfoRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  AuthInfoRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<AuthInfoProfileResponseDto>?> profile() async {
    RemoteDataState<AuthInfoProfileResponseDto>? dataState;

    await apiCaller.get(
      url: AppUrls.profile,
      token: await authService.token,
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<AuthInfoProfileResponseDto>(
          data,
          AuthInfoProfileResponseDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: networkResponse.data!,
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
  Future<RemoteDataState<AuthInfoDto>?> changePassword({
    required AuthInfoChangePasswordRequestDto data,
  }) async {
    RemoteDataState<AuthInfoDto>? dataState;

    await apiCaller.post(
      token: await authService.token,
      url: AppUrls.changePassword,
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<AuthInfoDto>(
          data,
          AuthInfoDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: networkResponse.data!,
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
  Future<RemoteDataState<AuthInfoDto>?> update({
    required AuthInfoUpdateRequestDto data,
  }) async {
    RemoteDataState<AuthInfoDto>? dataState;

    await apiCaller.post(
      token: await authService.token,
      url: AppUrls.update,
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<AuthInfoDto>(
          data,
          AuthInfoDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: networkResponse.data!,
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
  Future<RemoteDataState<Unit>?> changePhoneNumber({
    required AuthInfoChangePhoneNumberRequestDto data,
  }) async {
    RemoteDataState<Unit>? dataState;

    await apiCaller.post(
      token: await authService.token,
      url: AppUrls.changePhoneNumber,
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
  Future<RemoteDataState<AuthInfoDto>?> confirmNewPhoneNumber({
    required AuthInfoConfirmNewPhoneNumberRequestDto data,
  }) async {
    RemoteDataState<AuthInfoDto>? dataState;

    await apiCaller.post(
      token: await authService.token,
      url: AppUrls.confirmNewPhoneNumber,
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<AuthInfoDto>(
          data,
          AuthInfoDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: networkResponse.data!,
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
  Future<RemoteDataState<Unit>?> changeEmail({
    required AuthInfoChangeEmailRequestDto data,
  }) async {
    RemoteDataState<Unit>? dataState;

    await apiCaller.post(
      token: await authService.token,
      url: AppUrls.changeEmail,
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
  Future<RemoteDataState<AuthInfoDto>?> confirmNewEmail({
    required AuthInfoConfirmNewEmailRequestDto data,
  }) async {
    RemoteDataState<AuthInfoDto>? dataState;

    await apiCaller.post(
      token: await authService.token,
      url: AppUrls.confirmNewEmail,
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<AuthInfoDto>(
          data,
          AuthInfoDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: networkResponse.data!,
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
  Future<RemoteDataState<Unit>?> logout() async {
    RemoteDataState<Unit>? dataState;

    await apiCaller.post(
      token: await authService.token,
      url: AppUrls.logout,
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
}
