import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../general_operations_sheet_controller.dart';
import '../ui/general_operations_sheet_ui_state.dart';

final generalOperationSheetControllerProvider = NotifierProvider.autoDispose<GeneralOperationSheetController, GeneralOperationSheetUiState>(
  () {
    return GeneralOperationSheetController();
  },
);
