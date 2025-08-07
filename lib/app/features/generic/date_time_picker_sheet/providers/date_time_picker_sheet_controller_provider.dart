import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../date_time_picker_sheet_controller.dart';
import '../ui/date_time_picker_sheet_ui_state.dart';

final dateTimePickerSheetControllerProvider = NotifierProvider.autoDispose<DateTimePickerSheetController, DateTimePickerSheetUiState>(
  () {
    return DateTimePickerSheetController();
  },
);
