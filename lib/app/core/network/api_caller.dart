import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:ads_mah_mobile/app/core/env/env_configs.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/network/error_data.dart';
import 'package:ads_mah_mobile/app/providers/app_global_words_translation_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../error/exceptions.dart';
import '../values/constants/app_constants.dart';
import '../values/constants/app_urls.dart';
import 'app_dio_utils.dart';
import 'enums/app_status_code_enums.dart';
import 'interceptors/app_dio_error_interceptor.dart';
import 'interceptors/app_dio_logger_interceptor.dart';
import 'mock/app_dio_mock_interceptor.dart';
import 'mock/app_mock_config.dart';

const authorizationHeader = 'Authorization';

class ApiCaller {
  static const _tag = '';
  static bool isHandlingUnauthorized = false;
  static DateTime? _lastLoginTime;

  /// Call this after a successful login to prevent stale 401 responses
  /// from old sessions from triggering forced logout.
  static void onLoginSuccess() {
    isHandlingUnauthorized = false;
    _lastLoginTime = DateTime.now();
  }

  /// Returns true if a login happened recently (within 2 seconds).
  static bool get isInLoginCooldown =>
      _lastLoginTime != null &&
      DateTime.now().difference(_lastLoginTime!).inSeconds < 2;

  static ApiCaller? _instance;

  final Ref ref;

  late final Dio _dio;

  ApiCaller._({
    required this.ref,
  }) {
    _dio = Dio(
      BaseOptions(
        followRedirects: true,
        validateStatus: (int? status) {
          return status != null && status >= 200 && status < 500;
        },
        baseUrl: AppUrls.apiUrl,
        connectTimeout: const Duration(
          seconds: 120,
        ),
        receiveTimeout: const Duration(
          seconds: 120,
        ),
        sendTimeout: const Duration(
          seconds: 120,
        ),
        responseType: ResponseType.json,
        headers: {
          EnvConfigs.headerApplicationKey: EnvConfigs.headerApplicationValue,
        },
      ),
    );

    _dio.interceptors.addAll(
      [
        // Answers every request locally while the mock backend is on (see AppMockConfig).
        if (AppMockConfig.useMockApi) AppDioMockInterceptor(),
        AppDioLoggerInterceptor(),
        // AppDioAuthInterceptor(
        //   dio: _dio,
        //   ref: ref,
        // ),
        AppDioErrorInterceptor(
          ref: ref,
        ),
      ],
    );
  }

  static ApiCaller getInstance({
    required Ref ref,
  }) {
    _instance ??= ApiCaller._(
      ref: ref,
    );

    return _instance!;
  }

  Future<void> post({
    required String token,
    required String url,
    required Map<String, dynamic> data,
    Map<String, dynamic> queryParameters = const {},
    Options? options,
    CancelToken? cancelToken,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
    Function(int sent, int total)? onSendProgress,
    Function(int sent, int total)? onReceiveProgress,
  }) async =>
      await _call(
        actionCallback: () async {
          final requestOptions = await _getRequestOptions(
            token: token,
            responseType: ResponseType.json,
            options: options,
          );

          return _dio.post(
            url,
            data: data,
            queryParameters: queryParameters,
            options: requestOptions,
            cancelToken: cancelToken,
            onSendProgress: onSendProgress,
            onReceiveProgress: onReceiveProgress,
          );
        },
        onSuccess: onSuccess,
        onError: onError,
      );

  Future<void> postFormData({
    required String url,
    required String token,
    required FormData data,
    Map<String, dynamic> queryParameters = const {},
    CancelToken? cancelToken,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
    Function(int sent, int total)? onSendProgress,
    Function(int sent, int total)? onReceiveProgress,
  }) async {
    return await _call(
      actionCallback: () async {
        final requestOptions = await _getRequestOptions(
          token: token,
          responseType: ResponseType.json,
        );

        return _dio.post(
          url,
          data: data,
          queryParameters: queryParameters,
          options: requestOptions,
          cancelToken: cancelToken,
          onSendProgress: onSendProgress,
          onReceiveProgress: onReceiveProgress,
        );
      },
      onSuccess: onSuccess,
      onError: onError,
    );
  }

  Future<void> delete({
    required String token,
    required String url,
    required Map<String, dynamic> data,
    Map<String, dynamic> queryParameters = const {},
    CancelToken? cancelToken,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
  }) async =>
      await _call(
        actionCallback: () async {
          final requestOptions = await _getRequestOptions(
            token: token,
            responseType: ResponseType.json,
          );

          return _dio.delete(
            url,
            data: data,
            queryParameters: queryParameters,
            options: requestOptions,
            cancelToken: cancelToken,
          );
        },
        onSuccess: onSuccess,
        onError: onError,
      );

  Future<void> put({
    required String token,
    required String url,
    required Map<String, dynamic> data,
    Map<String, dynamic> queryParameters = const {},
    CancelToken? cancelToken,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
    Function(int sent, int total)? onSendProgress,
    Function(int sent, int total)? onReceiveProgress,
  }) async =>
      await _call(
        actionCallback: () async {
          final requestOptions = await _getRequestOptions(
            token: token,
            responseType: ResponseType.json,
          );

          return _dio.put(
            url,
            data: data,
            queryParameters: queryParameters,
            options: requestOptions,
            cancelToken: cancelToken,
            onSendProgress: onSendProgress,
            onReceiveProgress: onReceiveProgress,
          );
        },
        onSuccess: onSuccess,
        onError: onError,
      );

  Future<void> get({
    required String url,
    required String token,
    Map<String, dynamic> data = const {},
    Map<String, dynamic> queryParameters = const {},
    CancelToken? cancelToken,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
    Function(int sent, int total)? onReceiveProgress,
  }) async =>
      await _call(
        actionCallback: () async {
          final requestOptions = await _getRequestOptions(
            token: token,
            responseType: ResponseType.json,
          );

          return _dio.get(
            url,
            data: data,
            queryParameters: queryParameters,
            options: requestOptions,
            cancelToken: cancelToken,
            onReceiveProgress: onReceiveProgress,
          );
        },
        onSuccess: onSuccess,
        onError: onError,
      );

  Future<void> downloadFile({
    required String token,
    required String url,
    Map<String, dynamic> data = const {},
    Map<String, dynamic> queryParameters = const {},
    required String pathToSave,
    required CancelToken cancelToken,
    bool byChunks = false, // Only for large files and need to study use-case
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
    Function(int sent, int total)? onReceiveProgress,
  }) async =>
      await _call(
        actionCallback: () async {
          final requestOptions = await _getRequestOptions(
            token: token,
            responseType: ResponseType.stream,
            receiveTimeout: const Duration(
              minutes: 10,
            ),
            sentTimeout: const Duration(
              minutes: 10,
            ),
          );

          final response = await AppDioUtils.downloadWithChunks(
            dio: _dio,
            url: url,
            pathToSave: pathToSave,
            options: requestOptions,
            maxChunkCount: byChunks ? AppConstants.maxChunksCount : 1,
            cancelToken: cancelToken,
            onReceiveProgress: onReceiveProgress,
          );

          final isSuccess = AppStatusCodeEnum.isSuccess(
            code: response.statusCode ?? AppStatusCodeEnum.internalServerError.code,
          );

          if (isSuccess) {
            await onSuccess(
              response.data,
            );
          }

          return response;
        },
        onSuccess: (dynamic data) {},
        onError: onError,
      );

  Future<void> downloadFileAsBytesAndSave({
    required String token,
    required String url,
    Map<String, dynamic> data = const {},
    Map<String, dynamic> queryParameters = const {},
    required String pathToSave,
    CancelToken? cancelToken,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
    Function(int sent, int total)? onReceiveProgress,
  }) async =>
      await _call(
        actionCallback: () async {
          final requestOptions = await _getRequestOptions(
            token: token,
            responseType: ResponseType.bytes,
            receiveTimeout: const Duration(
              minutes: 10,
            ),
            sentTimeout: const Duration(
              minutes: 10,
            ),
          );

          Response<List<int>> response = await _dio.get<List<int>>(
            url,
            data: data,
            queryParameters: queryParameters,
            options: requestOptions,
            cancelToken: cancelToken,
            onReceiveProgress: onReceiveProgress,
          );

          if (response.statusCode == AppStatusCodeEnum.success.code) {
            final savedFile = await File(
              pathToSave,
            ).create(
              recursive: true,
            );

            await savedFile.writeAsBytes(
              response.data!,
              mode: FileMode.writeOnlyAppend,
              flush: true,
            );
          }

          return response;
        },
        onSuccess: onSuccess,
        onError: onError,
      );

  Future<Uint8List> downloadFileAsBytes({
    required String token,
    required String url,
    Map<String, dynamic> data = const {},
    Map<String, dynamic> queryParameters = const {},
    CancelToken? cancelToken,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
    Function(int sent, int total)? onReceiveProgress,
  }) async {
    late Uint8List fileBytes;

    await _call(
      actionCallback: () async {
        final requestOptions = await _getRequestOptions(
          token: token,
          responseType: ResponseType.bytes,
          receiveTimeout: const Duration(
            minutes: 10,
          ),
          sentTimeout: const Duration(
            minutes: 10,
          ),
        );

        Response<List<int>> response = await _dio.get<List<int>>(
          url,
          data: data,
          queryParameters: queryParameters,
          options: requestOptions,
          cancelToken: cancelToken,
          onReceiveProgress: onReceiveProgress,
        );

        if (response.statusCode == AppStatusCodeEnum.success.code) {
          fileBytes = Uint8List.fromList(
            response.data!,
          );

          onSuccess(
            response.data!,
          );
        }

        return response;
      },
      onSuccess: onSuccess,
      onError: onError,
    );

    return fileBytes;
  }

  Future<void> uploadFile({
    required String token,
    required String url,
    required FormData data,
    Map<String, dynamic> queryParameters = const {},
    CancelToken? cancelToken,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
    Function(int sent, int total)? onSendProgress,
    Function(int sent, int total)? onReceiveProgress,
  }) async =>
      await _call(
        actionCallback: () async {
          final requestOptions = await _getRequestOptions(
            token: token,
            responseType: ResponseType.json,
            receiveTimeout: const Duration(
              minutes: 10,
            ),
            sentTimeout: const Duration(
              minutes: 10,
            ),
          );

          return _dio.post(
            url,
            data: data,
            queryParameters: queryParameters,
            options: requestOptions,
            cancelToken: cancelToken,
            onSendProgress: onSendProgress,
            onReceiveProgress: onReceiveProgress,
          );
        },
        onSuccess: onSuccess,
        onError: onError,
      );

  ///region Private Functions

  Future<void> _call({
    required Future<Response<dynamic>> Function() actionCallback,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
  }) async {
    try {
      final response = await actionCallback.call();

      final isSuccess = AppStatusCodeEnum.isSuccess(
        code: response.statusCode ?? AppStatusCodeEnum.internalServerError.code,
      );

      if (isSuccess) {
        await onSuccess(
          response.data,
        );

        return;
      }

      _processNot200StatusCode(
        response: response,
        onSuccess: onSuccess,
        onError: onError,
      );
    } on ServerException catch (exception, stackTrace) {
      _exceptionHandling(
        exception: exception,
        stackTrace: stackTrace,
        onError: onError,
      );

      rethrow;
    } on DioException catch (exception, stackTrace) {
      // ADDED BY AZEZY
      if (exception.type == DioExceptionType.receiveTimeout ||
          exception.type == DioExceptionType.sendTimeout ||
          exception.type == DioExceptionType.connectionTimeout) {
        onError(
          null,
          'Request timeout',
        );

        return;
        // END ADDED BY AZEZY
      } else if (exception.response?.statusCode == AppStatusCodeEnum.unAuthorized.code ||
          exception.toString().toLowerCase().contains('unauthenticated')) {
        // Ignore stale 401 responses from old sessions
        if (_lastLoginTime != null &&
            DateTime.now().difference(_lastLoginTime!).inSeconds < 10) {
          return;
        }

        if (!isHandlingUnauthorized) {
          isHandlingUnauthorized = true;
          try {
            // Navigate to login FIRST
            try {
              final router = ref.read(
                goRouterProvider,
              );

              while (router.canPop()) {
                router.pop();
              }

              if (router.state.fullPath != AppRouterEnum.login.path) {
                router.replace(
                  AppRouterEnum.login.path,
                );
              }
            } catch (_) {}

            // Then attempt local cleanup
            try {
              final authService = ref.read(authServiceProvider);
              await authService.logout(
                isDeleteLogout: true,
                onSuccess: () {},
                onFailure: (_) {},
              );
            } catch (_) {}
          } finally {
            isHandlingUnauthorized = false;
          }
        }

        onError(
          null,
          ref
              .read(
                appLocalizationsProvider,
              )
              .yourAccessHasExpired,
        );

        return;
      } else if (exception.response?.statusCode == AppStatusCodeEnum.badRequest.code ||
          exception.response?.statusCode == AppStatusCodeEnum.unprocessableEntity.code) {
        final message = _processApiErrors(
          response: exception.response?.data ?? <String, dynamic>{},
        );

        onError(
          null,
          message,
        );

        return;
      }

      _exceptionHandling(
        exception: exception,
        stackTrace: stackTrace,
        onError: onError,
      );

      // CHANGED BY AZEZY
      // rethrow;
      return;
    } on Exception catch (exception, stackTrace) {
      _exceptionHandling(
        exception: exception,
        stackTrace: stackTrace,
        onError: onError,
      );

      rethrow;
    } catch (error, stackTrace) {
      // Errors thrown while parsing a response (TypeError, StateError from firstWhere...)
      // used to escape here and leave the screen loading or empty with no message.
      AppLogUtils.errorLog(
        message: 'Unexpected error while handling the response',
        exception: error,
        stackTrace: stackTrace,
      );

      await onError(
        null,
        error.toString(),
      );
    }
  }

  Future<Options> _getRequestOptions({
    required String token,
    Options? options,
    ResponseType? responseType,
    Duration? receiveTimeout,
    Duration? sentTimeout,
  }) async {
    final authorizationHeaders = <String, dynamic>{};
    if (token.isNotEmpty) {
      authorizationHeaders[authorizationHeader] = 'Bearer $token';
    }

    final requestOptions = options ?? Options();
    requestOptions.headers = requestOptions.headers ?? {};
    requestOptions.headers!['Accept'] = 'application/json';
    requestOptions.headers!['culture'] = 'ar-SA';
    requestOptions.headers!.addAll(
      authorizationHeaders,
    );

    if (responseType != null) {
      requestOptions.responseType = responseType;
    }

    if (receiveTimeout != null) {
      requestOptions.receiveTimeout = receiveTimeout;
    }

    if (sentTimeout != null) {
      requestOptions.sendTimeout = sentTimeout;
    }

    return requestOptions;
  }

  void _processNot200StatusCode({
    required final Response<dynamic> response,
    required Function(dynamic data) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
  }) {
    if (response.statusCode != null) {
      final appStatusCodeEnum = AppStatusCodeEnum.from(
        code: response.statusCode!,
      );

      String? key;
      String message = '';

      if (response.data is Map) {
        key = response.data['key'];
        message = response.data['message'] ?? '';
      }

      if (appStatusCodeEnum == AppStatusCodeEnum.unAuthorized) {
        // Ignore stale 401 responses from old sessions
        if (_lastLoginTime != null &&
            DateTime.now().difference(_lastLoginTime!).inSeconds < 10) {
          return;
        }

        if (!isHandlingUnauthorized) {
          isHandlingUnauthorized = true;
          try {
            // Navigate to login FIRST
            try {
              final router = ref.read(
                goRouterProvider,
              );

              while (router.canPop()) {
                router.pop();
              }

              if (router.state.fullPath != AppRouterEnum.login.path) {
                router.replace(
                  AppRouterEnum.login.path,
                );
              }
            } catch (_) {}

            // Then attempt local cleanup
            try {
              final authService = ref.read(authServiceProvider);
              authService.logout(
                isDeleteLogout: true,
                onSuccess: () {},
                onFailure: (_) {},
              );
            } catch (_) {}
          } finally {
            isHandlingUnauthorized = false;
          }
        }

        onError(
          key,
          ref.read(appLocalizationsProvider).yourAccessHasExpired,
        );
        return;
      }

      if (appStatusCodeEnum == AppStatusCodeEnum.badRequest) {
        message = _processApiErrors(
          response: response.data,
        );
      } else {
        if (response.data is Map) {
          message = response.data['message'] ?? '';
        }
      }

      if (message.isEmpty) {
        message = ref.read(
          appGlobalWordsTranslationProvider(
            appStatusCodeEnum.messageKey,
          ),
        );
      }

      message = message.trim();

      message.log(
        tag: _tag,
      );

      onError(
        key,
        message,
        // 'StatusCode ${response.statusCode}: $message',
      );
    }
  }

  void _exceptionHandling({
    required Exception exception,
    required StackTrace stackTrace,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
  }) {
    String exceptionMessage;

    if (exception is DioException && exception.message != null && exception.message!.isNotEmpty) {
      exceptionMessage = exception.message!;
    } else {
      exceptionMessage = exception
          .toString()
          .replaceAll(
            RegExp(r'(DioException|Exception)\s*\[.*\]:\s*'),
            '',
          )
          .trim();
    }

    String? key;

    final isDioCondition = exception is DioException;
    var isDataNullCondition = false;
    var isDataMapCondition = false;
    var isDataContainsKeyCondition = false;

    if (isDioCondition) {
      isDataNullCondition = exception.response?.data == null;
      isDataMapCondition = exception.response?.data is Map;

      if (isDataMapCondition) {
        isDataContainsKeyCondition = exception.response?.data['key'] != null;
      }
    }

    if (isDioCondition && !isDataNullCondition && isDataMapCondition && isDataContainsKeyCondition) {
      key = exception.response?.data['key'];
    }

    onError(
      key,
      exceptionMessage,
    );

    AppLogUtils.errorLog(
      message: exception.toString(),
      exception: exception,
      stackTrace: stackTrace,
    );
  }

  String _processApiErrors({
    required Map<String, dynamic> response,
  }) {
    final dataContainsErrorsCondition = response.containsKey(
      'errors',
    );
    final dataContainsMessageCondition = response.containsKey(
      'message',
    );
    if (dataContainsMessageCondition && !dataContainsErrorsCondition) {
      return response['message'] ?? '';
    }

    final errorsData = response['errors'];

    if (errorsData is Map) {
      final messages = <String>[];
      for (final entry in errorsData.entries) {
        final key = entry.key;
        final value = entry.value;
        if (value is List) {
          messages.add('$key:\n- ${value.join('\n- ')}\n');
        } else {
          messages.add('$key:\n- $value\n');
        }
      }

      return messages.join('\n').trim();
    }

    final errorsJson = jsonEncode(
      errorsData ?? [],
    );
    final parsedJson = jsonDecode(
      errorsJson,
    );

    final errors = List<AppError>.from(
      parsedJson.map(
        (element) => AppError.fromJson(
          element,
        ),
      ),
    );

    final message = errors.fold(
      '',
      (String message, AppError appError) {
        var errorMessages = appError.errorMessages.join(
          '\n- ',
        );

        return '$message${appError.propertyName}:\n- $errorMessages\n\n';
      },
    );

    return message.trim();
  }

  ///endregion Private Functions
}
