import 'dart:async';

import 'package:ads_mah_mobile/app/features/chat/domain/services/i_realtime_service.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/chat_repository_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/realtime_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/chat_ui_state.dart';

/// Controller for the chat list screen.
class ChatController extends AutoDisposeNotifier<ChatUiState> {
  StreamSubscription<ChatRealtimeEvent>? _realtimeSubscription;
  StreamSubscription<bool>? _connectionSubscription;

  @override
  ChatUiState build() {
    final state = _onInit();

    ref.onResume(
      () {
        _onResume();
      },
    );

    ref.onCancel(
      () {
        _onCancel();
      },
    );

    ref.onDispose(
      () {
        _onDispose();
      },
    );

    return state;
  }

  ///region Lifecycle

  ChatUiState _onInit() => const ChatUiState.initial();

  void _onDispose() {
    _realtimeSubscription?.cancel();
    _connectionSubscription?.cancel();
  }

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required int currentUserId,
    required String authToken,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    await _fetchChats(
      onFailure: onFailure,
    );
    await _connectToRealtime(
      currentUserId: currentUserId,
      authToken: authToken,
    );
  }

  Future<void> refreshChats({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      isRefreshing: true,
    );
    await _fetchChats(
      onFailure: onFailure,
    );
    state = state.copyWith(
      isRefreshing: false,
    );
  }

  Future<void> deleteChat({
    required int chatId,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required void Function() onSuccess,
  }) async {
    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      await repository.deleteChat(
        chatId: chatId,
      );

      final updatedChats = state.chats
          .where(
            (
              c,
            ) =>
                c.id != chatId,
          )
          .toList();
      state = state.copyWith(
        chats: updatedChats,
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

  Future<void> _fetchChats({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
    );

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      // Use GraphQL to fetch chats as per website implementation
      final chats = await repository.fetchChatsGraphQL();

      state = state.copyWith(
        isLoading: false,
        chats: chats,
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

  Future<void> _connectToRealtime({
    required int currentUserId,
    required String authToken,
  }) async {
    final realtimeService = ref.read(
      realtimeServiceProvider,
    );

    // Listen to connection status
    _connectionSubscription = realtimeService.connectionStatusStream.listen(
      (
        isConnected,
      ) {
        state = state.copyWith(
          isConnectedToRealtime: isConnected,
        );
      },
    );

    // Connect and subscribe
    await realtimeService.connect(
      authToken: authToken,
    );
    await realtimeService.subscribeToMessaging(
      userId: currentUserId,
    );

    // Subscribe to each chat
    for (final chat in state.chats) {
      await realtimeService.subscribeToChat(
        chatId: chat.id,
      );
    }

    // Listen to realtime events
    _realtimeSubscription = realtimeService.eventStream.listen(
      _handleRealtimeEvent,
    );
  }

  void _handleRealtimeEvent(
    ChatRealtimeEvent event,
  ) {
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
        _handleChatDeletedEvent(
          event,
        );
        break;
      case ChatRealtimeEventType.userOnlineStatusChanged:
        _handleUserOnlineStatusEvent(
          event,
        );
        break;
    }
  }

  void _handleTypingEvent(
    ChatRealtimeEvent event,
  ) {
    final updatedChats = state.chats.map(
      (
        chat,
      ) {
        if (chat.id == event.chatId) {
          return chat.copyWith(
            isOtherPartyTyping: true,
          );
        }
        return chat;
      },
    ).toList();

    state = state.copyWith(
      chats: updatedChats,
    );

    // Clear typing indicator after 2 seconds
    Future.delayed(
      const Duration(
        seconds: 2,
      ),
      () {
        final clearedChats = state.chats.map(
          (
            chat,
          ) {
            if (chat.id == event.chatId) {
              return chat.copyWith(
                isOtherPartyTyping: false,
              );
            }
            return chat;
          },
        ).toList();
        state = state.copyWith(
          chats: clearedChats,
        );
      },
    );
  }

  void _handleNewMessageEvent(
    ChatRealtimeEvent event,
  ) {
    // Refresh chats to get the new message
    // In production, you'd update the specific chat with new message data
    _fetchChats(
      onFailure: (
        _,
        __,
      ) async {},
    );
  }

  void _handleMessageReadEvent(
    ChatRealtimeEvent event,
  ) {
    // Update the chat's unread count
    final updatedChats = state.chats.map(
      (
        chat,
      ) {
        if (chat.id == event.chatId) {
          return chat.copyWith(
            unreadCount: 0,
          );
        }
        return chat;
      },
    ).toList();

    state = state.copyWith(
      chats: updatedChats,
    );
  }

  void _handleChatDeletedEvent(
    ChatRealtimeEvent event,
  ) {
    final updatedChats = state.chats
        .where(
          (
            c,
          ) =>
              c.id != event.chatId,
        )
        .toList();
    state = state.copyWith(
      chats: updatedChats,
    );
  }

  void _handleUserOnlineStatusEvent(
    ChatRealtimeEvent event,
  ) {
    // Update user online status in chats
    // This would require matching user IDs in the event payload
  }

  ///endregion Private Methods
}
