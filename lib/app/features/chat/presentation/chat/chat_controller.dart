import 'dart:async';

import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat_message.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/services/i_realtime_service.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/chat_repository_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/realtime_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../constants/chat_constants.dart';
import 'ui/chat_ui_state.dart';

/// Controller for the chat list screen.
class ChatController extends AutoDisposeNotifier<ChatUiState> {
  StreamSubscription<ChatRealtimeEvent>? _realtimeSubscription;
  StreamSubscription<bool>? _connectionSubscription;
  final Map<int, Timer> _typingTimers = {};
  bool _isDisposed = false;
  bool _hasConnectedOnce = false;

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
    _isDisposed = true;

    // The container may already be going away (app shutdown): don't let cleanup throw
    final IRealtimeService realtimeService;
    try {
      realtimeService = ref.read(realtimeServiceProvider);
    } catch (_) {
      _cancelLocalResources();
      return;
    }
    if (state.currentUserId != 0) {
      realtimeService.unsubscribeFromMessaging(userId: state.currentUserId);
    }
    for (final chat in state.chats) {
      realtimeService.unsubscribeFromChat(chatId: chat.id);
    }

    _cancelLocalResources();
  }

  void _cancelLocalResources() {
    _realtimeSubscription?.cancel();
    _connectionSubscription?.cancel();
    for (final timer in _typingTimers.values) {
      timer.cancel();
    }
    _typingTimers.clear();
  }

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final authService = ref.read(
      authServiceProvider,
    );
    final user = await authService.user;
    if (_isDisposed) return;
    final token = await authService.token;
    if (_isDisposed) return;

    final currentUserId = user?.id;
    final authToken = token;

    if (currentUserId == null || authToken.isEmpty) {
      return;
    }

    state = state.copyWith(
      currentUserId: currentUserId,
    );
    await fetchChats(
      onFailure: onFailure,
    );
    if (_isDisposed) return;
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
    await fetchChats(
      onFailure: onFailure,
    );
    if (_isDisposed) return;
    state = state.copyWith(
      isRefreshing: false,
    );
  }

  Future<void> deleteChats({
    required List<int> chatIds,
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
      await repository.deleteChats(
        chatIds: chatIds,
      );
      if (_isDisposed) return;

      final updatedChats = state.chats
          .where(
            (
              c,
            ) =>
                !chatIds.contains(c.id),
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

  Future<void> markChatAsReadLocally({
    required int chatId,
  }) async {
    state = state.copyWith(
      chats: state.chats.map((c) {
        if (c.id == chatId) {
          return c.copyWith(unreadCount: 0);
        }
        return c;
      }).toList(),
    );
  }

  void toggleSelectionMode() {
    state = state.copyWith(
      isSelectionMode: !state.isSelectionMode,
      selectedChatIds: {},
    );
  }

  void toggleChatSelection(
    int chatId,
  ) {
    final selectedIds = Set<int>.from(state.selectedChatIds);
    if (selectedIds.contains(chatId)) {
      selectedIds.remove(chatId);
    } else {
      selectedIds.add(chatId);
    }

    state = state.copyWith(
      selectedChatIds: selectedIds,
      // specific behavior: if last item deselected, maybe exit selection mode?
      // For now, let's keep it manual or auto-exit if empty can be added.
    );
  }

  void selectAllChats() {
    if (state.isAllSelected) {
      state = state.copyWith(selectedChatIds: {});
    } else {
      state = state.copyWith(
        selectedChatIds: state.chats.map((e) => e.id).toSet(),
      );
    }
  }

  Future<void> deleteSelectedChats({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required void Function() onSuccess,
  }) async {
    if (state.selectedChatIds.isEmpty) return;

    await deleteChats(
      chatIds: state.selectedChatIds.toList(),
      onFailure: onFailure,
      onSuccess: () {
        toggleSelectionMode(); // Exit selection mode after deletion
        onSuccess();
      },
    );
  }

  Future<void> deleteSingleChat({
    required int chatId,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required void Function() onSuccess,
  }) async {
    await deleteChats(
      chatIds: [chatId],
      onFailure: onFailure,
      onSuccess: onSuccess,
    );
  }

  ///endregion Events

  ///region Private Methods

  Future<void> fetchChats({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      state = state.copyWith(
        isLoading: true,
        errorMessage: null,
      );
    } else {
      if (state.isLoadMoreLoading || !state.hasMoreChats) return;
      state = state.copyWith(isLoadMoreLoading: true);
    }

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      final chats = await repository.fetchChatsGraphQL(
        currentUserId: state.currentUserId,
        offset: isLoadMore ? state.chats.length : 0,
      );
      if (_isDisposed) return;

      if (isLoadMore) {
        state = state.copyWith(
          chats: [
            ...state.chats,
            ...chats,
          ],
          isLoadMoreLoading: false,
          hasMoreChats: chats.isNotEmpty,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          chats: chats,
          hasMoreChats: chats.isNotEmpty,
        );
      }
    } catch (e) {
      if (_isDisposed) return;
      state = state.copyWith(
        isLoading: false,
        isLoadMoreLoading: false,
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
    await _connectionSubscription?.cancel();
    _connectionSubscription = realtimeService.connectionStatusStream.listen(
      (
        isConnected,
      ) {
        if (!_isDisposed) {
          state = state.copyWith(
            isConnectedToRealtime: isConnected,
          );
          if (isConnected) {
            if (!_hasConnectedOnce) {
              // Skip the first connection — chats were already fetched in afterViewReady
              _hasConnectedOnce = true;
            } else if (state.chats.isNotEmpty) {
              debugPrint('🔄 ChatController($hashCode): Reconnected! Fetching missed chats...');
              fetchChats(
                onFailure: (msg, type) async {
                  debugPrint('❌ ChatController($hashCode): Failed to refetch after reconnect: $msg');
                },
              );
            }
          }
        }
      },
    );

    _realtimeSubscription = realtimeService.eventStream.listen(
      _handleRealtimeEvent,
    );

    await realtimeService.connect(
      authToken: authToken,
    );
    if (_isDisposed) return;
    await realtimeService.subscribeToMessaging(
      userId: currentUserId,
    );
    if (_isDisposed) return;
    for (final chat in state.chats) {
      await realtimeService.subscribeToChat(
        chatId: chat.id,
      );
      if (_isDisposed) return;
    }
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
      case ChatRealtimeEventType.reviewRequested:
      case ChatRealtimeEventType.reviewSubmitted:
      case ChatRealtimeEventType.reviewIgnored:
        _handleReviewEvent(
          event,
        );
        break;
    }
  }

  void _handleTypingEvent(
    ChatRealtimeEvent event,
  ) {
    final chatId = event.chatId;

    if (event.senderId != null && event.senderId != state.currentUserId) {
      _updateUserPresence(
        userId: event.senderId!,
        isOnline: true,
      );
    }

    state = state.copyWith(
      chats: state.chats.map(
        (c) {
          if (c.id == chatId) {
            return c.copyWith(
              isOtherPartyTyping: true,
            );
          }
          return c;
        },
      ).toList(),
    );

    // Reset/Start timer
    _typingTimers[chatId]?.cancel();
    _typingTimers[chatId] = Timer(
      const Duration(
        seconds: ChatConstants.incomingTypingTimeoutSeconds,
      ),
      () {
        state = state.copyWith(
          chats: state.chats.map(
            (element) {
              if (element.id == chatId) {
                return element.copyWith(
                  isOtherPartyTyping: false,
                );
              }
              return element;
            },
          ).toList(),
        );

        _typingTimers.remove(
          chatId,
        );
      },
    );
  }

  void _handleNewMessageEvent(
    ChatRealtimeEvent event,
  ) {
    final chatId = event.chatId;
    final payload = event.payload;

    if (event.senderId != null && event.senderId != state.currentUserId) {
      _updateUserPresence(
        userId: event.senderId!,
        isOnline: true,
      );
    }

    // Check if chat exists in state
    final index = state.chats.indexWhere(
      (element) => element.id == chatId,
    );

    if (index == -1) {
      // New chat session or one we don't have yet, re-fetch all
      fetchChats(
        onFailure: (
          _,
          __,
        ) async {},
      ).then(
        (_) {
          // Subscribe to the new chat
          ref
              .read(
                realtimeServiceProvider,
              )
              .subscribeToChat(
                chatId: chatId,
              );
        },
      );

      return;
    }

    // Update existing chat
    final chat = state.chats[index];

    // If payload contains message data, update locally
    ChatMessage? lastMsg;
    try {
      if (payload != null) {
        // The message might be directly in the payload or under a 'message' or 'chatMessage' key
        final messageData = (payload.containsKey('message') && payload['message'] is Map)
            ? payload['message']
            : (payload.containsKey('chatMessage') && payload['chatMessage'] is Map)
                ? payload['chatMessage']
                : payload;
        lastMsg = ChatMessage.fromJson(
          Map<String, dynamic>.from(
            messageData,
          ),
        );
      }
    } catch (e) {
      debugPrint(
        'Error parsing message in ChatController: $e',
      );
    }

    if (lastMsg == null) {
      // Fallback if parsing failed
      fetchChats(
        onFailure: (
          _,
          __,
        ) async {},
      );
      return;
    }

    final isFromOthers = lastMsg.senderId != state.currentUserId;

    // 💡 Also prepend the new message to chat.messages so that when ChatDetailsController
    // initializes with this Chat object, the message is immediately visible.
    final updatedMessages = [lastMsg, ...chat.messages];

    final updatedChat = chat.copyWith(
      lastMessage: lastMsg,
      messages: updatedMessages,
      unreadCount: isFromOthers ? (chat.unreadCount + 1) : chat.unreadCount,
      updatedAt: DateTime.now(),
      isOtherPartyTyping: false,
    );

    // Move to top
    final otherChats = state.chats.where((c) => c.id != chatId).toList();
    state = state.copyWith(
      chats: [updatedChat, ...otherChats],
    );

    // Cancel typing timer for this chat
    _typingTimers[chatId]?.cancel();
    _typingTimers.remove(chatId);
  }

  void _handleMessageReadEvent(
    ChatRealtimeEvent event,
  ) {
    // Other party read OUR messages, or we read theirs (sync)
    final chatId = event.chatId;

    if (event.senderId != null && event.senderId != state.currentUserId) {
      _updateUserPresence(
        userId: event.senderId!,
        isOnline: true,
      );
    }

    state = state.copyWith(
      chats: state.chats.map(
        (c) {
          if (c.id == chatId) {
            return c.copyWith(unreadCount: 0);
          }
          return c;
        },
      ).toList(),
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

  void _handleReviewEvent(
    ChatRealtimeEvent event,
  ) {
    // Refresh the chat in the list to update review badges
    fetchChats(
      onFailure: (
        _,
        __,
      ) async {},
    );
  }

  void _handleUserOnlineStatusEvent(
    ChatRealtimeEvent event,
  ) {
    final userId = event.senderId;
    if (userId == null) return;

    final isOnline = event.payload?['isOnline'] as bool? ?? event.payload?['is_online'] as bool? ?? false;
    final lastSeenAtStr = event.payload?['lastSeenAt'] as String? ?? event.payload?['last_seen_at'] as String?;

    _updateUserPresence(
      userId: userId,
      isOnline: isOnline,
      lastSeenAt: lastSeenAtStr,
    );
  }

  void _updateUserPresence({
    required int userId,
    required bool isOnline,
    String? lastSeenAt,
  }) {
    state = state.copyWith(
      chats: state.chats.map((chat) {
        if (chat.adUser.id == userId) {
          return chat.copyWith(
            adUser: chat.adUser.copyWith(
              isOnline: isOnline,
              lastSeenAt: isOnline ? null : (lastSeenAt ?? DateTime.now().toIso8601String()),
            ),
          );
        } else if (chat.sender.id == userId) {
          return chat.copyWith(
            sender: chat.sender.copyWith(
              isOnline: isOnline,
              lastSeenAt: isOnline ? null : (lastSeenAt ?? DateTime.now().toIso8601String()),
            ),
          );
        }
        return chat;
      }).toList(),
    );
  }

  ///endregion Private Methods
}
