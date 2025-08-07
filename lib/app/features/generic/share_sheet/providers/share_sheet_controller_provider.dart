import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../share_sheet_controller.dart';
import '../ui/share_sheet_ui_state.dart';

final shareSheetControllerProvider = NotifierProvider.autoDispose<ShareSheetController, ShareSheetUiState>(
  () {
    return ShareSheetController();
  },
);
