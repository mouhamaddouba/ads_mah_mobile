import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../review_sheet_controller.dart';
import '../ui/review_sheet_ui_state.dart';

final reviewSheetControllerProvider = NotifierProvider.autoDispose<ReviewSheetController, ReviewSheetUiState>(
  () {
    return ReviewSheetController();
  },
);
