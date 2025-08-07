import 'dart:async';

import 'package:dio/dio.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/network/enums/app_status_code_enums.dart';
import 'package:ads_mah_mobile/app/core/network/jwt/jwt_utils.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';
import 'package:ads_mah_mobile/app/features/auth/data/models/remote/request/auth_refresh_request_dto.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_device_id_service_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_remote_data_source_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../routing/app_router_provider.dart';
import '../../../routing/app_router_routes.dart';
import '../../utils/app_package_utils.dart';
import '../api_caller.dart';

class AppDioAuthInterceptor extends Interceptor {
  var _isRefreshing = false;
  Completer<bool>? _refreshCompleter;

  final Dio dio;
  final Ref ref;

  final AuthService authService;

  AppDioAuthInterceptor({
    required this.dio,
    required this.ref,
  }) : authService = ref.read(
          authServiceProvider,
        );

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final authorizationHeaders = options.headers[authorizationHeader]?.toString() ?? '';

    // To skip refresh api and any un-authorized one from token expiration check
    if (options.path == AppUrls.refresh || authorizationHeaders.isEmpty) {
      return handler.next(
        options,
      );
    }

    var token = await authService.token;
    final isTokenExpired = JwtUtils.isTokenExpired(
      token: token,
    );
    if (isTokenExpired) {
      'Token expired. Attempting to refresh...'.log();

      final isTokenRefreshed = await _refreshToken().timeout(
        Duration(
          seconds: 10,
        ),
        onTimeout: () {
          'Token refresh timed out.'.log();
          return false;
        },
      );

      if (!isTokenRefreshed) {
        AppLogUtils.errorLog(
          message: 'Token refresh failed. Rejecting request.',
        );

        return handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.unknown,
            response: Response(
              requestOptions: options,
              statusCode: 401,
              statusMessage: 'Unauthorized',
            ),
          ),
          true,
        );
      }

      token = await authService.token;
      options.headers[authorizationHeader] = 'Bearer $token';
    }

    return handler.next(
      options,
    );
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final statusCode = err.response?.statusCode ?? -1;
    final appStatusCodeEnum = AppStatusCodeEnum.from(
      code: statusCode,
    );

    // Cause it is processed in AppDioErrorInterceptor
    if (appStatusCodeEnum != AppStatusCodeEnum.unAuthorized && appStatusCodeEnum != AppStatusCodeEnum.forbidden) {
      return handler.next(
        err,
      );
    }

    ///region Authorization error

    final isTokenRefreshed = await _refreshToken();
    if (isTokenRefreshed) {
      final token = await authService.token;
      final requestOptions = err.requestOptions;
      requestOptions.headers[authorizationHeader] = 'Bearer $token';

      try {
        final response = await dio.fetch(
          requestOptions,
        );

        return handler.resolve(
          response,
        );
      } catch (exception) {
        return super.onError(
          err,
          handler,
        );
      }
    }

    final router = ref.read(
      goRouterProvider,
    );

    try {
      while (router.canPop()) {
        router.pop();
      }
    } catch (exception) {
      AppLogUtils.errorLog(
        message: 'Routing navigating to login failed.',
        exception: exception,
      );
    }

    if (router.state.fullPath != AppRouterEnum.login.path) {
      router.replace(
        AppRouterEnum.login.path,
      );
    }

    handler.next(
      DioException(
        requestOptions: err.requestOptions,
        type: DioExceptionType.unknown,
        response: Response(
          requestOptions: err.requestOptions,
          statusCode: AppStatusCodeEnum.unAuthorized.code,
          statusMessage: AppStatusCodeEnum.unAuthorized.messageKey,
        ),
      ),
    );

    ///endregion Authorization error
  }

  Future<bool> _refreshToken() async {
    if (_isRefreshing) {
      return _refreshCompleter?.future ??
          Future.value(
            false,
          );
    }

    _isRefreshing = true;
    _refreshCompleter = Completer();

    try {
      final version = await AppPackageUtils.version;

      final authDeviceIdService = ref.read(
        authDeviceIdServiceProvider,
      );
      final deviceId = await authDeviceIdService.read();

      final authRemoteDataSource = ref.read(
        authRemoteDataSourceProvider,
      );
      final remoteDataState = await authRemoteDataSource.refresh(
        data: AuthRefreshRequestDto(
          accessToken: await authService.token,
          refreshToken: await authService.refreshToken,
          deviceId: deviceId,
          usedAppVersion: version,
        ),
      );

      await authService.saveToken(
        token: remoteDataState!.data.accessToken,
      );

      _refreshCompleter!.complete(
        true,
      );
    } on ServerException catch (exception) {
      _refreshCompleter!.complete(
        false,
      );

      AppLogUtils.errorLog(
        exception: exception,
        message: 'Unexpected error during token refresh.',
      );
    }

    _isRefreshing = false;

    return _refreshCompleter!.future;
  }
}
