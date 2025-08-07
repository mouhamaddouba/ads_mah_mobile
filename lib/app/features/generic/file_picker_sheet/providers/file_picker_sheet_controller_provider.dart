import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../file_picker_sheet_controller.dart';
import '../ui/file_picker_sheet_ui_state.dart';

final filePickerSheetControllerProvider = NotifierProvider.autoDispose<FilePickerSheetController, FilePickerSheetUiState>(
  () {
    return FilePickerSheetController();
  },
);
