import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../chat_controller.dart';
import '../ui/chat_ui_state.dart';

/// Provider for the chat list controller.
final chatControllerProvider =
    NotifierProvider.autoDispose<ChatController, ChatUiState>(
  () {
    return ChatController();
  },
);
