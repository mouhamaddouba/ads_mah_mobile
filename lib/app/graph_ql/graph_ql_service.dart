import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_print_utils.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:graphql/client.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class GraphQLService {
  final Ref ref;
  final String apiUrl = AppUrls.apiUrl;
  final String webSocketUrl = 'wss://your-api.com/graphql';

  GraphQLService._({
    required this.ref,
  });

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
        result.exception.toString().log();

        await onFailure(
          'Query result exception: ${result.exception}',
        );

        return;
      }

      if (result.data == null) {
        await onFailure(
          'Query null data',
        );

        return;
      }

      await onSuccess(
        result.data!,
      );
    } catch (exception) {
      await onFailure(
        'Query exception: $exception',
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
        result.exception.toString().log();

        await onFailure(
          'Mutation result exception: ${result.exception}',
        );

        return;
      }

      if (result.data == null) {
        await onFailure(
          'Mutation null data',
        );

        return;
      }

      await onSuccess(
        result.data!,
      );
    } catch (exception) {
      await onFailure(
        'Mutation exception: $exception',
      );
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