import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../favorites_controller.dart';
import '../ui/favorites_ui_state.dart';

final favoritesControllerProvider = NotifierProvider.autoDispose<FavoritesController, FavoritesUiState>(
  () {
    return FavoritesController();
  },
);
