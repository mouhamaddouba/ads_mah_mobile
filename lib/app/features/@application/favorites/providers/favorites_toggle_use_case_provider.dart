import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/favorites_toggle_use_case.dart';
import 'favorites_repository_provider.dart';

final favoritesToggleUseCaseProvider = Provider.autoDispose<FavoritesToggleUseCase>(
  (ref) {
    final favoritesRepository = ref.read(
      favoritesRepositoryProvider,
    );

    return FavoritesToggleUseCase(
      repository: favoritesRepository,
    );
  },
);
