import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../choose_color_sheet_controller.dart';
import '../ui/choose_color_sheet_ui_state.dart';

final chooseColorSheetControllerProvider = NotifierProvider.autoDispose<ChooseColorSheetController, ChooseColorSheetUiState>(
  () {
    return ChooseColorSheetController();
  },
);
