import 'dart:async';

import 'package:ads_mah_mobile/app/features/chat/domain/services/i_realtime_service.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/chat_repository_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/realtime_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/chat_details_ui_state.dart';

/// Controller for the chat details screen.
class ChatDetailsController extends AutoDisposeNotifier<ChatDetailsUiState> {
  StreamSubscription<ChatRealtimeEvent>? _realtimeSubscription;
  Timer? _typingDebounce;
  Timer? _incomingTypingTimer;

  @override
  ChatDetailsUiState build() {
    final state = _onInit();

    ref.onDispose(
      () {
        _onDispose();
      },
    );

    return state;
  }

  ///region Lifecycle

  ChatDetailsUiState _onInit() => const ChatDetailsUiState.initial();

  void _onDispose() {
    _realtimeSubscription?.cancel();
    _typingDebounce?.cancel();
    _incomingTypingTimer?.cancel();
  }

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required int chatId,
    required int currentUserId,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    )
    onFailure,
  }) async {
    state = state.copyWith(
      currentUserId: currentUserId,
    );
    await _fetchChatDetails(
      chatId: chatId,
      onFailure: onFailure,
    );
    await _fetchMessages(
      chatId: chatId,
      onFailure: onFailure,
    );
    await _subscribeToChat(
      chatId: chatId,
    );
  }

  Future<void> sendTextMessage({
    required String content,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    )
    onFailure,
  }) async {
    if (content.trim().isEmpty || state.chat == null) return;

    state = state.copyWith(
      isSendingMessage: true,
    );

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      final message = await repository.sendTextMessage(
        chatId: state.chat!.id,
        content: content,
      );

      state = state.copyWith(
        isSendingMessage: false,
        messages: [
          message,
          ...state.messages,
        ],
        isOtherPartyOnline: true,
        otherPartyLastSeenAt: DateTime.now(),
      );
    } catch (e) {
      state = state.copyWith(
        isSendingMessage: false,
      );
      await onFailure(
        e.toString(),
        DialogTypeEnum.error,
      );
    }
  }

  Future<void> sendImageMessage({
    required String imagePath,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    )
    onFailure,
  }) async {
    if (state.chat == null) return;

    state = state.copyWith(
      isSendingMessage: true,
    );

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      final message = await repository.sendImageMessage(
        chatId: state.chat!.id,
        imagePath: imagePath,
      );

      state = state.copyWith(
        isSendingMessage: false,
        messages: [
          message,
          ...state.messages,
        ],
        isOtherPartyOnline: true,
        otherPartyLastSeenAt: DateTime.now(),
      );
    } catch (e) {
      state = state.copyWith(
        isSendingMessage: false,
      );
      await onFailure(
        e.toString(),
        DialogTypeEnum.error,
      );
    }
  }

  void onTextChanged(
    String text,
  ) {
    // Debounce typing indicator to avoid spamming
    _typingDebounce?.cancel();
    _typingDebounce = Timer(
      const Duration(
        milliseconds: 500,
      ),
      () {
        _sendTypingIndicator();
      },
    );
  }

  Future<void> requestReview({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    )
    onFailure,
    required void Function() onSuccess,
  }) async {
    if (state.chat == null) return;

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      await repository.requestReview(
        chatId: state.chat!.id,
      );

      state = state.copyWith(
        canRequestReview: false,
      );
      onSuccess();
    } catch (e) {
      await onFailure(
        e.toString(),
        DialogTypeEnum.error,
      );
    }
  }

  Future<void> submitReview({
    required int rating,
    required String comment,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    )
    onFailure,
    required void Function() onSuccess,
  }) async {
    if (state.chat == null) return;

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      await repository.submitReview(
        chatId: state.chat!.id,
        rating: rating,
        comment: comment,
      );

      state = state.copyWith(
        showReviewSection: false,
        canRequestReview: true, // Now buyer can request review from vendor
      );
      onSuccess();
    } catch (e) {
      await onFailure(
        e.toString(),
        DialogTypeEnum.error,
      );
    }
  }

  void ignoreReview() {
    state = state.copyWith(
      showReviewSection: false,
      canRequestReview: true, // Re-enable for the other party?
      // Actually, if I ignore, the other party sees the button again.
      // We'll trust the backend sync for this, but local state update:
    );
  }

  Future<void> deleteChat({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    )
    onFailure,
    required void Function() onSuccess,
  }) async {
    if (state.chat == null) return;

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      await repository.deleteChat(
        chatId: state.chat!.id,
      );
      onSuccess();
    } catch (e) {
      await onFailure(
        e.toString(),
        DialogTypeEnum.error,
      );
    }
  }

  ///endregion Events

  ///region Private Methods

  Future<void> _fetchChatDetails({
    required int chatId,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    )
    onFailure,
  }) async {
    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      final chats = await repository.getChats();
      final chat = chats.firstWhere(
        (
          c,
        ) =>
            c.id == chatId,
      );

      final otherParty = chat.getOtherParty(
        state.currentUserId,
      );

      state = state.copyWith(
        chat: chat,
        canRequestReview: chat.canRequestReview,
        showReviewSection: chat.hasReviewPending,
        isOtherPartyOnline: otherParty.isOnline,
        otherPartyLastSeenAt: otherParty.lastSeenAt != null
            ? DateTime.tryParse(
                otherParty.lastSeenAt!,
              )
            : null,
      );
    } catch (e) {
      // If we can't fetch chat details, we might still proceed with messages
      // but UI will be limited.
    }
  }

  Future<void> _fetchMessages({
    required int chatId,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    )
    onFailure,
  }) async {
    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
    );

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      final messages = await repository.getChatMessages(
        chatId: chatId,
      );

      state = state.copyWith(
        isLoading: false,
        messages: messages,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
      await onFailure(
        e.toString(),
        DialogTypeEnum.error,
      );
    }
  }

  Future<void> _subscribeToChat({
    required int chatId,
  }) async {
    final realtimeService = ref.read(
      realtimeServiceProvider,
    );

    await realtimeService.subscribeToChat(
      chatId: chatId,
    );

    _realtimeSubscription = realtimeService.eventStream.listen(
      (
        event,
      ) {
        if (event.chatId != chatId &&
            event.type != ChatRealtimeEventType.chatDeleted) return;

        switch (event.type) {
          case ChatRealtimeEventType.typing:
            _handleTypingEvent(
              event,
            );
            break;
          case ChatRealtimeEventType.messageSent:
            _handleNewMessageEvent(
              event,
            );
            break;
          case ChatRealtimeEventType.messageRead:
            _handleMessageReadEvent(
              event,
            );
            break;
          case ChatRealtimeEventType.chatDeleted:
            if (event.chatId == chatId) {
              // TODO: Navigate back or show "Chat Deleted" message
            }
            break;
          case ChatRealtimeEventType.userOnlineStatusChanged:
            _handleOnlineStatusEvent(
              event,
            );
            break;
          default:
            break;
        }
      },
    );
  }

  void _handleTypingEvent(
    ChatRealtimeEvent event,
  ) {
    if (event.senderId != state.currentUserId) {
      state = state.copyWith(
        isOtherPartyTyping: true,
        isOtherPartyOnline: true,
        otherPartyLastSeenAt: DateTime.now(),
      );

      // Reset typing timer - correctly debounce multiple incoming events
      _incomingTypingTimer?.cancel();
      _incomingTypingTimer = Timer(
        const Duration(
          seconds: 2,
        ),
        () {
          // FIXME:
          // if (!mounted) return;
          state = state.copyWith(
            isOtherPartyTyping: false,
          );
        },
      );
    }
  }

  void _handleOnlineStatusEvent(
    ChatRealtimeEvent event,
  ) {
    if (event.senderId != state.currentUserId) {
      final isOnline = event.payload?['isOnline'] as bool? ?? false;
      state = state.copyWith(
        isOtherPartyOnline: isOnline,
        otherPartyLastSeenAt: DateTime.now(),
      );
    }
  }

  void _handleNewMessageEvent(
    ChatRealtimeEvent event,
  ) {
    // If it's a message from other party, update status
    if (event.senderId != state.currentUserId) {
      state = state.copyWith(
        isOtherPartyOnline: true,
        otherPartyLastSeenAt: DateTime.now(),
      );
    }

    _fetchMessages(
      chatId: event.chatId,
      onFailure: (
        _,
        __,
      ) async {},
    );
  }

  void _handleMessageReadEvent(
    ChatRealtimeEvent event,
  ) {
    if (event.senderId != state.currentUserId) {
      state = state.copyWith(
        isOtherPartyOnline: true,
        otherPartyLastSeenAt: DateTime.now(),
      );
    }

    // Mark messages as read
    final updatedMessages = state.messages.map(
      (
        msg,
      ) {
        if (msg.senderId == state.currentUserId && msg.readAt == null) {
          return msg.copyWith(
            readAt: DateTime.now(),
          );
        }
        return msg;
      },
    ).toList();

    state = state.copyWith(
      messages: updatedMessages,
    );
  }

  Future<void> _sendTypingIndicator() async {
    if (state.chat == null) return;

    final realtimeService = ref.read(
      realtimeServiceProvider,
    );
    await realtimeService.sendTypingIndicator(
      chatId: state.chat!.id,
      senderId: state.currentUserId,
    );
  }

  ///endregion Private Methods
}
