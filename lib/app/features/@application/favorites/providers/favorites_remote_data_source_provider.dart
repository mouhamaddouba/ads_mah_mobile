import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';

import '../data/data_sources/favorites_remote_data_source.dart';

final favoritesRemoteDataSourceProvider = Provider.autoDispose<FavoritesRemoteDataSource>(
  (ref) {
    final apiCaller = ref.read(
      apiCallerProvider,
    );

    final authService = ref.read(
      authServiceProvider,
    );

    return FavoritesRemoteDataSourceImpl(
      apiCaller: apiCaller,
      authService: authService,
    );
  },
);
