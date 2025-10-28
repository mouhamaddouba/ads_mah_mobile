import 'package:graphql/client.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class GraphQLService {
  late GraphQLClient _client;
  final Ref ref;
  final String apiUrl = 'https://your-api.com/graphql';
  final String webSocketUrl = 'wss://your-api.com/graphql';

  GraphQLService._({
    required this.ref,
  }) {
    final httpLink = HttpLink(
      apiUrl,
      defaultHeaders: {},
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

    // if you want hybrid (queries + subscriptions), you may use Link.split
    final link = Link.split(
      (
        Request request,
      ) =>
          request.isSubscription,
      webSocketLink,
      httpLink,
    );

    _client = GraphQLClient(
      link: link,
      cache: GraphQLCache(
        store: InMemoryStore(),
      ),
    );
  }

  static GraphQLService? _instance;

  static GraphQLService getInstance({
    required Ref ref,
  }) {
    _instance ??= GraphQLService._(
      ref: ref,
    );
    return _instance!;
  }

  Future<QueryResult> query({
    required String document,
    Map<String, dynamic>? variables,
  }) {
    final options = QueryOptions(
      document: gql(
        document,
      ),
      variables: variables ?? {},
    );
    return _client.query(
      options,
    );
  }

  Future<QueryResult> mutate({
    required String document,
    Map<String, dynamic>? variables,
  }) {
    final options = MutationOptions(
      document: gql(
        document,
      ),
      variables: variables ?? {},
    );
    return _client.mutate(
      options,
    );
  }

// Stream<FetchResult> subscribe(String document, { Map<String, dynamic>? variables }) {
//   final options = SubscriptionOptions(
//     document: gql(document,),
//     variables: variables ?? {},
//   );
//   return _client.subscribe(options,);
// }
}