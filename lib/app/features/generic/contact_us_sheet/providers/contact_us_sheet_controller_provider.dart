import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../contact_us_sheet_controller.dart';
import '../ui/contact_us_sheet_ui_state.dart';

final contactUsSheetControllerProvider = NotifierProvider.autoDispose<ContactUsSheetController, ContactUsSheetUiState>(
  () {
    return ContactUsSheetController();
  },
);
