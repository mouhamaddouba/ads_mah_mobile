import 'package:ads_mah_mobile/app/core/network/api_caller_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/chat_repository_impl.dart';
import '../domain/repositories/i_chat_repository.dart';

/// Provider for the chat repository.
final chatRepositoryProvider = Provider<IChatRepository>(
  (
    ref,
  ) {
    final apiCaller = ref.read(
      apiCallerProvider,
    );
    final authService = ref.read(
      authServiceProvider,
    );
    final graphQLService = ref.read(
      graphQLServiceProvider,
    );

    return ChatRepositoryImpl(
      apiCaller: apiCaller,
      authService: authService,
      graphQLService: graphQLService,
    );
  },
);
