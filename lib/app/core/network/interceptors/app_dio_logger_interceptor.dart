import 'package:dio/dio.dart';

import '../../log/app_log_utils.dart';

class AppDioLoggerInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    AppLogUtils.infoLog(
      message: '${options.method} => ${options.baseUrl}${options.path}',
    );

    final rangeHeader = options.headers['range'];
    if (rangeHeader != null) {
      AppLogUtils.debugLog(
        message: 'Range => $rangeHeader',
      );
    }

    handler.next(
      options,
    );
  }

  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    final requestOptions = response.requestOptions;

    AppLogUtils.infoLog(
      message: '${requestOptions.method} => (StatusCode: ${response.statusCode}) ${requestOptions.path}',
    );

    handler.next(
      response,
    );
  }
}
