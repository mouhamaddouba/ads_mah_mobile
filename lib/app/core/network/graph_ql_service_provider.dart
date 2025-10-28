import 'package:ads_mah_mobile/app/core/network/graph_ql_service.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final graphQLServiceProvider = Provider<GraphQLService>(
  (
    Ref ref,
  ) {
    return GraphQLService.getInstance(
      ref: ref,
    );
  },
);