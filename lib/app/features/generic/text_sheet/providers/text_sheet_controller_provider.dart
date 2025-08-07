import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../text_sheet_controller.dart';
import '../ui/text_sheet_ui_state.dart';

final textSheetControllerProvider = NotifierProvider.autoDispose<TextSheetController, TextSheetUiState>(
  () {
    return TextSheetController();
  },
);
