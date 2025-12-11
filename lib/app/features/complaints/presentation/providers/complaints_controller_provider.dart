import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../complaints_controller.dart';
import '../ui/complaints_ui_state.dart';

final complaintsControllerProvider =
    NotifierProvider.autoDispose<ComplaintsController, ComplaintsUiState>(
  () {
    return ComplaintsController();
  },
);