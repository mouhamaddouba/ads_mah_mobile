import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../category_types_select_controller.dart';
import '../ui/category_types_select_ui_state.dart';

final categoryTypesSelectControllerProvider = NotifierProvider<CategoryTypesSelectController, CategoryTypesSelectUiState>(
  () {
    return CategoryTypesSelectController();
  },
);
