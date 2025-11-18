import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../categories_controller.dart';
import '../ui/categories_ui_state.dart';

final categoriesControllerProvider =
    NotifierProvider.autoDispose<CategoriesController, CategoriesUiState>(
  () {
    return CategoriesController();
  },
);