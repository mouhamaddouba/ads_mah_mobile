import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../contact_us_controller.dart';
import '../ui/contact_us_ui_state.dart';

final contactUsControllerProvider = NotifierProvider.autoDispose<ContactUsController, ContactUsUiState>(
  () {
    return ContactUsController();
  },
);
