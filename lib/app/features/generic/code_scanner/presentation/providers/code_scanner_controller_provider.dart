import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../code_scanner_controller.dart';
import '../ui/code_scanner_ui_state.dart';

final codeScannerControllerProvider = NotifierProvider.autoDispose<CodeScannerController, CodeScannerUiState>(
  () {
    return CodeScannerController();
  },
);
