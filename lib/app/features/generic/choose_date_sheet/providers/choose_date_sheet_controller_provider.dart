import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../choose_date_sheet_controller.dart';
import '../ui/choose_date_sheet_ui_state.dart';

final chooseDateSheetControllerProvider = NotifierProvider.autoDispose<ChooseDateSheetController, ChooseDateSheetUiState>(
  () {
    return ChooseDateSheetController();
  },
);
