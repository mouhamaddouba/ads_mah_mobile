import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/favorites_get_all_use_case.dart';
import 'favorites_repository_provider.dart';

final favoritesGetAllUseCaseProvider = Provider.autoDispose<FavoritesGetAllUseCase>(
  (ref) {
    final favoritesRepository = ref.read(
      favoritesRepositoryProvider,
    );

    return FavoritesGetAllUseCase(
      repository: favoritesRepository,
    );
  },
);
