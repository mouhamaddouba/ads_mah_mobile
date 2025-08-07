import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../categories_select_controller.dart';
import '../ui/categories_select_ui_state.dart';

final categoriesSelectControllerProvider = NotifierProvider.autoDispose<CategoriesSelectController, CategoriesSelectUiState>(
  () {
    return CategoriesSelectController();
  },
);
