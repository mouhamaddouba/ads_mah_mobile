import 'dart:io';

import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/app_global_words_translation_provider.dart';
import '../../error/enums/app_failures_enum.dart';
import '../../log/app_log_utils.dart';
import '../../network_response/network_response.dart';
import '../enums/app_status_code_enums.dart';

class AppDioErrorInterceptor extends Interceptor {
  final Ref ref;

  AppDioErrorInterceptor({
    required this.ref,
  });
  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    final statusCode = response.statusCode ?? -1;
    final data = response.data;

    final isOk = AppStatusCodeEnum.isSuccess(
      code: statusCode,
    );

    if (isOk) {
      return handler.next(
        response,
      );
    }

    NetworkResponse? networkResponse;
    if (data is Map<String, dynamic>) {
      networkResponse = NetworkResponse.fromJson(
        data,
        null,
      );
    }

    if (!isOk) {
      return handler.reject(
        DioException(
          requestOptions: response.requestOptions,
          message: networkResponse?.message,
        ),
      );
    }
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) {
    final statusCode = err.response?.statusCode ?? -1;
    final appStatusCodeEnum = AppStatusCodeEnum.from(
      code: statusCode,
    );

    // Cause it is processed in AppDioAuthInterceptor
    if (appStatusCodeEnum == AppStatusCodeEnum.unAuthorized || appStatusCodeEnum == AppStatusCodeEnum.forbidden) {
      return handler.next(
        err,
      );
    }

    final data = err.response?.data;
    final options = err.requestOptions;
    final requestPath = '${options.baseUrl}${options.path}';

    var isNetworkResponse = false;

    final isDataMap = data is Map<String, dynamic>;
    if (isDataMap) {
      isNetworkResponse = networkResponseRequiredKeys.every(
        (key) => data.containsKey(
          key,
        ),
      );
    }

    NetworkResponse? networkResponse;
    if (isNetworkResponse) {
      networkResponse = NetworkResponse.fromJson(
        data,
        null,
      );
    }

    final requestOptions = err.requestOptions;

    final isNetworkError = err.type == DioExceptionType.connectionError ||
        err.error is SocketException ||
        err.toString().toLowerCase().contains('socketexception') ||
        err.toString().toLowerCase().contains('failed host lookup') ||
        err.toString().toLowerCase().contains('network is unreachable');

    final message = networkResponse?.message ??
        data?['exception'] ??
        (isNetworkError
            ? ref.read(appGlobalWordsTranslationProvider(AppFailuresEnum.noInternetConnection.messageKey))
            : 'An unexpected error occurred');

    final error = err.copyWith(
      message: message,
    );

    // Only log the localized message for clean console
    AppLogUtils.errorLog(
      message: '${requestOptions.method} => ${requestOptions.path}: ${error.message}',
    );

    return handler.next(
      error,
    );
  }
}
