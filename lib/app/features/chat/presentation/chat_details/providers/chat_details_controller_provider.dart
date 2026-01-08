import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../chat_details_controller.dart';
import '../ui/chat_details_ui_state.dart';

/// Provider for the chat details controller.
final chatDetailsControllerProvider =
    NotifierProvider.autoDispose<ChatDetailsController, ChatDetailsUiState>(
  () {
    return ChatDetailsController();
  },
);
