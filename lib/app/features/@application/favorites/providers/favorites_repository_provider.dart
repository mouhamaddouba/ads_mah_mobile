import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/favorites_repository_impl.dart';
import '../domain/repositories/favorites_repository.dart';
import 'favorites_remote_data_source_provider.dart';

final favoritesRepositoryProvider = Provider.autoDispose<FavoritesRepository>(
  (ref) {
    final favoritesRemoteDataSource = ref.read(
      favoritesRemoteDataSourceProvider,
    );

    return FavoritesRepositoryImpl(
      remoteDataSource: favoritesRemoteDataSource,
    );
  },
);
