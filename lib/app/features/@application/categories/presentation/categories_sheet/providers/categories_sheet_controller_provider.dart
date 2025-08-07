import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../categories_sheet_controller.dart';
import '../ui/categories_sheet_ui_state.dart';

final categoriesSheetControllerProvider = NotifierProvider.autoDispose<CategoriesSheetController, CategoriesSheetUiState>(
  () {
    return CategoriesSheetController();
  },
);
