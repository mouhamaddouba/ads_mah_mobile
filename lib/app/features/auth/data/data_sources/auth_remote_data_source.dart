import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/remote_data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';

import '../models/remote/auth_dto.dart';
import '../models/remote/request/auth_confirm_request_dto.dart';
import '../models/remote/request/auth_forgot_password_request_dto.dart';
import '../models/remote/request/auth_login_as_guest_request_dto.dart';
import '../models/remote/request/auth_login_request_dto.dart';
import '../models/remote/request/auth_refresh_request_dto.dart';
import '../models/remote/request/auth_register_request_dto.dart';
import '../models/remote/request/auth_resend_confirm_code_request_dto.dart';
import '../models/remote/request/auth_reset_password_request_dto.dart';
import '../models/remote/response/auth_refresh_response_dto.dart';
import '../models/remote/response/auth_register_response_dto.dart';

abstract class AuthRemoteDataSource {
  Future<RemoteDataState<AuthRegisterResponseDto>?> register({
    required AuthRegisterRequestDto data,
  });

  Future<RemoteDataState<AuthDto>?> login({
    required AuthLoginRequestDto data,
  });

  Future<RemoteDataState<AuthDto>?> loginAsGuest({
    required AuthLoginAsGuestRequestDto data,
  });

  Future<RemoteDataState<AuthRefreshResponseDto>?> refresh({
    required AuthRefreshRequestDto data,
  });

  Future<RemoteDataState<Unit>?> confirm({
    required AuthConfirmRequestDto data,
  });

  Future<RemoteDataState<Unit>?> resendConfirmCode({
    required AuthResendConfirmCodeRequestDto data,
  });

  Future<RemoteDataState<Unit>?> forgotPassword({
    required AuthForgotPasswordRequestDto data,
  });

  Future<RemoteDataState<Unit>?> resetPassword({
    required AuthResetPasswordRequestDto data,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiCaller apiCaller;

  AuthRemoteDataSourceImpl({
    required this.apiCaller,
  });

  @override
  Future<RemoteDataState<AuthRegisterResponseDto>?> register({
    required AuthRegisterRequestDto data,
  }) async {
    RemoteDataState<AuthRegisterResponseDto>? dataState;

    await apiCaller.post(
      token: '',
      url: AppUrls.register,
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<AuthRegisterResponseDto>(
          data,
          AuthRegisterResponseDto.fromJson,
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
  Future<RemoteDataState<AuthDto>?> login({
    required AuthLoginRequestDto data,
  }) async {
    RemoteDataState<AuthDto>? dataState;

    await apiCaller.post(
      token: '',
      url: AppUrls.login,
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<AuthDto>(
          data,
          AuthDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            key: networkResponse.key,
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
  Future<RemoteDataState<AuthDto>?> loginAsGuest({
    required AuthLoginAsGuestRequestDto data,
  }) async {
    RemoteDataState<AuthDto>? dataState;

    await apiCaller.post(
      token: '',
      url: AppUrls.loginAsGuest,
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<AuthDto>(
          data,
          AuthDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            key: networkResponse.key,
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
  Future<RemoteDataState<AuthRefreshResponseDto>?> refresh({
    required AuthRefreshRequestDto data,
  }) async {
    RemoteDataState<AuthRefreshResponseDto>? dataState;

    await apiCaller.post(
      token: '',
      url: AppUrls.refresh,
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<AuthRefreshResponseDto>(
          data,
          AuthRefreshResponseDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            key: networkResponse.key,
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
  Future<RemoteDataState<Unit>?> confirm({
    required AuthConfirmRequestDto data,
  }) async {
    RemoteDataState<Unit>? dataState;

    await apiCaller.post(
      token: '',
      url: AppUrls.confirm,
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson(
          data,
          null,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            key: networkResponse.key,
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
  Future<RemoteDataState<Unit>?> forgotPassword({
    required AuthForgotPasswordRequestDto data,
  }) async {
    RemoteDataState<Unit>? dataState;

    await apiCaller.post(
      token: '',
      url: AppUrls.forgotPassword,
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson(
          data,
          null,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            key: networkResponse.key,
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
  Future<RemoteDataState<Unit>?> resendConfirmCode({
    required AuthResendConfirmCodeRequestDto data,
  }) async {
    RemoteDataState<Unit>? dataState;

    await apiCaller.post(
      token: '',
      url: AppUrls.resendConfirmCode,
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson(
          data,
          null,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            key: networkResponse.key,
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
  Future<RemoteDataState<Unit>?> resetPassword({
    required AuthResetPasswordRequestDto data,
  }) async {
    RemoteDataState<Unit>? dataState;

    await apiCaller.post(
      token: '',
      url: AppUrls.resetPassword,
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson(
          data,
          null,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            key: networkResponse.key,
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
