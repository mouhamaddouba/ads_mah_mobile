import 'package:ads_mah_mobile/app/core/error/enums/app_failures_enum.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network/mock/app_mock_config.dart';
import 'package:ads_mah_mobile/app/core/network/mock/mock_database.dart';
import 'package:ads_mah_mobile/app/core/network/mock/mock_graphql_link.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_print_utils.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/providers/app_global_words_translation_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:graphql/client.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class GraphQLService {
  final Ref ref;
  final String apiUrl = AppUrls.apiUrl;
  final String webSocketUrl = 'wss://your-api.com/graphql';

  GraphQLService._({
    required this.ref,
  });

  static final MockGraphQLLink _mockLink = MockGraphQLLink();

  static GraphQLService? _instance;

  static GraphQLService getInstance({
    required Ref ref,
  }) {
    _instance ??= GraphQLService._(
      ref: ref,
    );
    return _instance!;
  }

  Future<GraphQLClient> _getClient({
    final String? path,
    final String? customPath,
  }) async {
    final Map<String, String> headers = {};

    final authService = ref.read(
      authServiceProvider,
    );
    final authToken = await authService.token;
    if (authToken.isNotNullOrEmpty) {
      headers['Authorization'] = 'Bearer $authToken';
    }

    if (AppMockConfig.useMockApi) {
      // Viewer of the mock backend = the user of the stored token (null for guests).
      final match = RegExp(r'mock-token-(\d+)').firstMatch(authToken);
      MockDatabase.instance.loggedInUserId = match == null ? null : int.tryParse(match.group(1)!);

      return GraphQLClient(
        link: _mockLink,
        cache: GraphQLCache(),
        defaultPolicies: DefaultPolicies(
          query: Policies(fetch: FetchPolicy.networkOnly),
          mutate: Policies(fetch: FetchPolicy.networkOnly),
        ),
      );
    }

    final finalPath = customPath ?? '${AppUrls.apiUrl}${path ?? ''}';
    finalPath.log();

    // final httpLink = HttpLink(
    //   finalPath,
    //   defaultHeaders: headers,
    // );

    final httpLink = HttpLink(
      finalPath,
      defaultHeaders: headers,
      // httpClient: LoggingClient(),
    );

    final webSocketLink = WebSocketLink(
      webSocketUrl,
      config: SocketClientConfig(
        autoReconnect: true,
        inactivityTimeout: Duration(
          seconds: 120,
        ),
      ),
    );

    final link = Link.split(
      (
        Request request,
      ) =>
          request.isSubscription,
      webSocketLink,
      httpLink,
    );

    return GraphQLClient(
      link: link,
      cache: GraphQLCache(),
    );
  }

  Future<void> query({
    String? path,
    String? customPath,
    required String document,
    Map<String, dynamic>? variables,
    required Future<void> Function(
      Map<String, dynamic> result,
    ) onSuccess,
    required Future<void> Function(
      String message,
    ) onFailure,
    // Only for simulating errors after seconds
    int? forceErrorAfterSeconds,
  }) async {
    if (forceErrorAfterSeconds != null) {
      await Future.delayed(
        Duration(
          seconds: forceErrorAfterSeconds,
        ),
      );

      await onFailure(
        'Forced error after $forceErrorAfterSeconds seconds',
      );

      return;
    }

    try {
      final options = QueryOptions(
        document: gql(
          document,
        ),
        variables: variables ?? {},
        queryRequestTimeout: Duration(
          seconds: 120,
        ),
      );
      final client = await _getClient(
        path: path,
        customPath: customPath,
      );

      final result = await client.query(
        options,
      );

      // document.log();
      // result.log();
      AppPrintUtils.appPrint(
        variables,
      );
      AppPrintUtils.appPrint(
        document,
      );
      AppPrintUtils.appPrint(
        result,
      );

      if (result.hasException) {
        final statusCode = result.context.entry<HttpLinkResponseContext>()?.statusCode;

        await onFailure(
          await _getErrorMessage(
            result.exception,
            statusCode: statusCode,
          ),
        );

        return;
      }

      if (result.data == null) {
        final responseContext = result.context.entry<HttpLinkResponseContext>();
        if (responseContext?.statusCode == 401) {
          await _handleUnauthorized();
          await onFailure(
            ref.read(appLocalizationsProvider).yourAccessHasExpired,
          );
        } else {
          await onFailure(
            ref.read(appGlobalWordsTranslationProvider(AppFailuresEnum.serverFailure.messageKey)),
          );
        }

        return;
      }

      await onSuccess(
        result.data!,
      );
    } catch (exception) {
      await onFailure(
        await _getErrorMessage(exception),
      );
    }
  }

  Future<void> mutation({
    String? path,
    String? customPath,
    required String document,
    Map<String, dynamic>? variables,
    required Future<void> Function(
      Map<String, dynamic> result,
    ) onSuccess,
    required Future<void> Function(
      String message,
    ) onFailure,
    // Only for simulating errors after seconds
    int? forceErrorAfterSeconds,
  }) async {
    if (forceErrorAfterSeconds != null) {
      await Future.delayed(
        Duration(
          seconds: forceErrorAfterSeconds,
        ),
      );

      await onFailure(
        'Forced error after $forceErrorAfterSeconds seconds',
      );

      return;
    }

    try {
      final options = MutationOptions(
        document: gql(
          document,
        ),
        variables: variables ?? {},
        queryRequestTimeout: Duration(
          seconds: 120,
        ),
      );
      final client = await _getClient(
        path: path,
        customPath: customPath,
      );

      final result = await client.mutate(
        options,
      );

      // document.log();
      // result.log();
      // AppPrintUtils.appPrint(document);
      AppPrintUtils.appPrint(variables);
      AppPrintUtils.appPrint(document);
      AppPrintUtils.appPrint(result);

      if (result.hasException) {
        final statusCode = result.context.entry<HttpLinkResponseContext>()?.statusCode;

        await onFailure(
          await _getErrorMessage(
            result.exception,
            statusCode: statusCode,
          ),
        );

        return;
      }

      if (result.data == null) {
        final responseContext = result.context.entry<HttpLinkResponseContext>();
        if (responseContext?.statusCode == 401) {
          await _handleUnauthorized();
          await onFailure(
            ref.read(appLocalizationsProvider).yourAccessHasExpired,
          );
        } else {
          await onFailure(
            ref.read(appGlobalWordsTranslationProvider(AppFailuresEnum.serverFailure.messageKey)),
          );
        }

        return;
      }

      await onSuccess(
        result.data!,
      );
    } catch (exception) {
      await onFailure(
        await _getErrorMessage(exception),
      );
    }
  }

  Future<String> _getErrorMessage(
    dynamic exception, {
    int? statusCode,
  }) async {
    final exceptionStr = exception.toString().toLowerCase();

    bool isUnauthorized = statusCode == 401;

    // Check for session invalidation (401, FormatException, etc.)
    if (!isUnauthorized) {
      if (exceptionStr.contains('401') ||
          exceptionStr.contains('unauthorized') ||
          exceptionStr.contains('unauthenticated') ||
          exceptionStr.contains('responseformatexception') ||
          exceptionStr.contains('unexpected character') ||
          exceptionStr.contains('formatexception') ||
          exceptionStr.contains('doctype html') ||
          exceptionStr.contains('unexpected character at offset 0') ||
          exceptionStr.contains('unexpected character (at offset 0)')) {
        isUnauthorized = true;
      }

      // Type-based checks for GraphQL specific exceptions
      if (!isUnauthorized && exception is OperationException) {
        final linkEx = exception.linkException;
        if (linkEx != null) {
          final linkExStr = linkEx.toString().toLowerCase();
          if (linkExStr.contains('401') ||
              linkExStr.contains('unauthorized') ||
              linkExStr.contains('unauthenticated') ||
              linkExStr.contains('format') ||
              linkExStr.contains('unexpected')) {
            isUnauthorized = true;
          }
        }

        // Check for specific categories in graphqlErrors
        for (final error in exception.graphqlErrors) {
          final msg = error.message.toLowerCase();
          if (msg.contains('unauthenticated') || msg.contains('unauthorized')) {
            isUnauthorized = true;
            break;
          }
          if (error.extensions != null) {
            final category = error.extensions!['category']?.toString().toLowerCase();
            if (category == 'authentication' || category == 'authorization') {
              isUnauthorized = true;
              break;
            }
          }
        }
      }
    }

    if (isUnauthorized) {
      await _handleUnauthorized();
      return ref.read(appLocalizationsProvider).yourAccessHasExpired;
    }

    // Check for common connection errors
    if (exceptionStr.contains('socketexception') ||
        exceptionStr.contains('failed host lookup') ||
        exceptionStr.contains('connection refused') ||
        exceptionStr.contains('network is unreachable') ||
        exceptionStr.contains('os error') ||
        exceptionStr.contains('no address associated with hostname') ||
        exceptionStr.contains('errno = 7') ||
        exceptionStr.contains('handshakeexception')) {
      return ref.read(
        appGlobalWordsTranslationProvider(
          AppFailuresEnum.noInternetConnection.messageKey,
        ),
      );
    }

    if (exceptionStr.contains('timeout')) {
      return ref.read(
        appGlobalWordsTranslationProvider(
          AppFailuresEnum.serverFailure.messageKey,
        ),
      );
    }

    // Parse validation errors from GraphQL
    if (exception is OperationException && exception.graphqlErrors.isNotEmpty) {
      final List<String> errorMessages = [];

      for (final e in exception.graphqlErrors) {
        var hasNestedErrors = false;

        if (e.extensions != null) {
          final ext = e.extensions!;
          final nestedErrors = ext['errors'] ?? ext['validation'];

          if (nestedErrors is Map) {
            hasNestedErrors = true;
            for (final entry in nestedErrors.entries) {
              final key = entry.key;
              final value = entry.value;
              if (value is List) {
                errorMessages.add('$key:\n- ${value.join('\n- ')}\n');
              } else {
                errorMessages.add('$key:\n- $value\n');
              }
            }
          }
        }

        if (!hasNestedErrors) {
          errorMessages.add(e.message);
        }
      }

      if (errorMessages.isNotEmpty) {
        return errorMessages.join('\n').trim();
      }
    }

    // Default generic server error
    return ref.read(
      appGlobalWordsTranslationProvider(
        AppFailuresEnum.serverFailure.messageKey,
      ),
    );
  }

  Future<void> _handleUnauthorized() async {
    if (ApiCaller.isHandlingUnauthorized) return;
    ApiCaller.isHandlingUnauthorized = true;

    AppLogUtils.errorLog(message: 'DEBUG: Triggering forced logout due to session invalidation');

    try {
      // Navigate to login FIRST to ensure user sees the login screen
      // even if logout cleanup fails
      try {
        final router = ref.read(goRouterProvider);
        AppFunctionUtils.delay(
          callback: () {
            // Go to login and clear stack
            router.go(AppRouterEnum.login.path);
          },
        );
      } catch (e) {
        AppLogUtils.errorLog(message: 'DEBUG: Navigation failed: $e');
      }

      // Then attempt local cleanup (no API call since isDeleteLogout: true)
      try {
        final authService = ref.read(authServiceProvider);
        await authService.logout(
          isDeleteLogout: true,
          onSuccess: () {},
          onFailure: (_) {},
        );
      } catch (e) {
        AppLogUtils.errorLog(message: 'DEBUG: Logout cleanup failed: $e');
      }
    } finally {
      ApiCaller.isHandlingUnauthorized = false;
    }
  }

// Stream<FetchResult> subscribe(String document, { Map<String, dynamic>? variables }) {
//   final options = SubscriptionOptions(
//     document: gql(document,),
//     variables: variables ?? {},
//   );
//   return _client.subscribe(options,);
// }
}
