import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/global_widgets/attachments/ui/attachments_ui_state.dart';

import '../attachments_controller.dart';

final attachmentsControllerProvider =
    NotifierProvider.autoDispose<AttachmentsController, AttachmentsUiState>(
  () {
    return AttachmentsController();
  },
);