import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../application/favorites_service.dart';

final favoritesServiceProvider = Provider.autoDispose<FavoritesService>(
  (ref) {
    return FavoritesService(
      ref: ref,
    );
  },
);
