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
  }) async {
    final Map<String, String> headers = {};

    final authService = ref.read(
      authServiceProvider,
    );
    final authToken = await authService.token;

    if (authToken != null && authToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer $authToken';
    }

    print(
      authToken,
    );

    final httpLink = HttpLink(
      '${AppUrls.apiUrl}${path ?? ''}',
      defaultHeaders: headers,
    );

    final webSocketLink = WebSocketLink(
      webSocketUrl,
      config: SocketClientConfig(
        autoReconnect: true,
        inactivityTimeout: Duration(
          seconds: 30,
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
    required String document,
    Map<String, dynamic>? variables,
    required Future<void> Function(
      Map<String, dynamic> result,
    ) onSuccess,
    required Future<void> Function(
      String message,
    ) onFailure,
  }) async {
    try {
      final options = QueryOptions(
        document: gql(
          document,
        ),
        variables: variables ?? {},
      );
      final client = await _getClient(
        path: path,
      );

      final result = await client.query(
        options,
      );

      if (result.hasException) {
        await onFailure(
          'Result exception:\n${result.data}',
        );
        return;
      }

      if (result.data == null) {
        await onFailure(
          'Null data',
        );
        return;
      }

      await onSuccess(
        result.data!,
      );
    } catch (e) {
      await onFailure(
        'Exception:\n$e',
      );
    }
  }

  Future<void> mutate({
    String? path,
    required String document,
    Map<String, dynamic>? variables,
    required Future<void> Function(
      Map<String, dynamic> result,
    ) onSuccess,
    required Future<void> Function(
      String message,
    ) onFailure,
  }) async {
    try {
      final options = MutationOptions(
        document: gql(
          document,
        ),
        variables: variables ?? {},
      );
      final client = await _getClient(
        path: path,
      );

      final result = await client.mutate(
        options,
      );

      if (result.hasException) {
        await onFailure(
          'Result exception:\n${result.data}',
        );
        return;
      }

      if (result.data == null) {
        await onFailure(
          'Null data',
        );
        return;
      }

      await onSuccess(
        result.data!,
      );
    } catch (e) {
      await onFailure(
        'Exception:\n$e',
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