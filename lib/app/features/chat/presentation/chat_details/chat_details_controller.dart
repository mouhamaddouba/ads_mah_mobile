import 'dart:async';

import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_image_video_utils.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/constants/ads_constants.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat_message.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/services/i_realtime_service.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/chat/providers/chat_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/chat_repository_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/realtime_service_provider.dart';
import 'package:ads_mah_mobile/app/features/users/core/values/constants/users_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../constants/chat_constants.dart';
import 'ui/chat_details_ui_state.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';

/// Controller for the chat details screen.
class ChatDetailsController extends AutoDisposeNotifier<ChatDetailsUiState> {
  StreamSubscription<ChatRealtimeEvent>? _realtimeSubscription;
  StreamSubscription<bool>? _connectionSubscription;
  Timer? _typingDebounce;
  Timer? _incomingTypingTimer;
  Timer? _activeStatusUpdateTimer;
  Timer? _statusRefreshTimer;
  DateTime? _lastTypingSent;
  bool _isDisposed = false;
  void Function()? _onChatDeleted;

  @override
  ChatDetailsUiState build() {
    final state = _onInit();

    ref.onDispose(
      () {
        _isDisposed = true;
        _onDispose();
      },
    );

    return state;
  }

  ///region Lifecycle

  ChatDetailsUiState _onInit() {
    _startStatusRefreshTimer();
    return ChatDetailsUiState.initial();
  }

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
    if (state.chat != null) {
      realtimeService.unsubscribeFromChat(chatId: state.chat!.id);
    }

    _cancelLocalResources();
  }

  void _cancelLocalResources() {
    _connectionSubscription?.cancel();
    _realtimeSubscription?.cancel();
    _typingDebounce?.cancel();
    _incomingTypingTimer?.cancel();
    _activeStatusUpdateTimer?.cancel();
    _statusRefreshTimer?.cancel();
  }

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required Chat chat,
    required String authToken,
    required void Function() onChatDeleted,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    await _preprocessChatDetails(
      chat: chat,
      authToken: authToken,
      onChatDeleted: onChatDeleted,
      onFailure: onFailure,
    );
  }

  Future<void> _preprocessChatDetails({
    required Chat chat,
    required String authToken,
    required void Function() onChatDeleted,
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
    state = state.copyWith(
      currentUserId: user?.id,
      isLoading: true, // Keep loading while we fetch fresh data
    );

    _onChatDeleted = onChatDeleted;

    // Apply chat data immediately with messages so the screen is not empty
    await _applyChatToState(chat);

    if (state.chat != null) {
      // Clear unread count in the list locally for instant UI update
      try {
        await ref
            .read(
              chatControllerProvider.notifier,
            )
            .markChatAsReadLocally(
              chatId: chat.id,
            );
      } catch (e) {
        // ChatController might not be initialized yet, ignore
      }

      await _markChatAsRead(
        chatId: chat.id,
        receiverId: state.currentUserId ?? 0,
      );

      // Connect and subscribe to realtime
      await _connectToRealtime(
        chatId: chat.id,
        authToken: authToken,
      );
      if (_isDisposed) return;

      // Send real-time read receipt to notify the other party we opened and read the chat
      try {
        final realtimeService = ref.read(
          realtimeServiceProvider,
        );
        await realtimeService.sendReadReceipt(
          chatId: chat.id,
          receiverId: state.currentUserId ?? 0,
        );
      } catch (_) {}

      _startActiveStatusUpdate();
    }
  }

  void _startActiveStatusUpdate() {
    _activeStatusUpdateTimer?.cancel();
    _activeStatusUpdateTimer = Timer.periodic(
      const Duration(
        seconds: ChatConstants.activeStatusUpdateIntervalSeconds,
      ),
      (
        timer,
      ) {
        _updateLastSeen();
        state = state.copyWith(
          lastStatusUpdateAt: DateTime.now(),
        );
      },
    );
  }

  Future<void> _markChatAsRead({
    required int chatId,
    required int receiverId,
  }) async {
    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      await repository.markChatAsRead(
        chatId: chatId,
        receiverId: receiverId,
      );
      if (_isDisposed) return;
    } catch (e) {
      // Non-critical error, can ignore or log
    }
  }

  Future<void> sendTextMessage({
    required String content,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (content.trim().isEmpty || state.chat == null) {
      return;
    }

    final optimisticMessage = ChatMessage(
      id: -DateTime.now().millisecondsSinceEpoch, // temporary unique negative ID
      chatId: state.chat!.id,
      senderId: state.currentUserId,
      content: content,
      type: ChatMessageType.text,
      imageUrl: null,
      createdAt: DateTime.now(),
      readAt: null,
      status: MessageStatus.loading,
    );

    final updatedList = [
      optimisticMessage,
      ...state.messages,
    ]..sort(
        (a, b) => b.createdAt.compareTo(
          a.createdAt,
        ),
      );

    state = state.copyWith(
      messages: updatedList,
    );

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      final message = await repository.sendTextMessage(
        chatId: state.chat!.id,
        content: content,
      );
      if (_isDisposed) return;

      _lastTypingSent = null;
      _typingDebounce?.cancel();

      // Replace optimistic message with real message
      final updatedMessages = state.messages.map((m) {
        if (m.id == optimisticMessage.id) {
          return message.copyWith(status: MessageStatus.sent);
        }
        return m;
      }).toList();

      state = state.copyWith(
        messages: updatedMessages,
      );
    } catch (e) {
      // Update optimistic message to show error
      final updatedMessages = state.messages.map(
        (
          m,
        ) {
          if (m.id == optimisticMessage.id) {
            return m.copyWith(
              status: MessageStatus.error,
            );
          }
          return m;
        },
      ).toList();

      state = state.copyWith(
        messages: updatedMessages,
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
    ) onFailure,
  }) async {
    if (state.chat == null) {
      return;
    }

    // Convert to jpeg
    final jpeg = await AppImageVideoUtils.xFileToJpegXFileWithCompress(
      originalFile: XFile(
        imagePath,
      ),
      maxWidth: AdsConstants.webpMaxImageWidth,
      maxHeight: AdsConstants.webpMaxImageHeight,
    );
    if (_isDisposed) return;

    if (jpeg == null) {
      await onFailure(
        'Some error happened during image processing',
        DialogTypeEnum.error,
      );
      return;
    }

    final finalImagePath = jpeg.path;

    final optimisticMessage = ChatMessage(
      id: -DateTime.now().millisecondsSinceEpoch, // temporary unique negative ID
      chatId: state.chat!.id,
      senderId: state.currentUserId,
      content: 'Sent an image', // Placeholder content
      type: ChatMessageType.image,
      imageUrl: finalImagePath,
      createdAt: DateTime.now(),
      readAt: null,
      status: MessageStatus.loading,
    );

    final updatedList = [
      optimisticMessage,
      ...state.messages,
    ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    state = state.copyWith(
      messages: updatedList,
    );

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      final message = await repository.sendImageMessage(
        chatId: state.chat!.id,
        imagePath: finalImagePath,
      );
      if (_isDisposed) return;

      _lastTypingSent = null;
      _typingDebounce?.cancel();

      // Replace optimistic message with real message
      final updatedMessages = state.messages.map(
        (
          m,
        ) {
          if (m.id == optimisticMessage.id) {
            return message.copyWith(
              status: MessageStatus.sent,
            );
          }
          return m;
        },
      ).toList();

      state = state.copyWith(
        messages: updatedMessages,
      );
    } catch (e) {
      // Update optimistic message to show error
      final updatedMessages = state.messages.map(
        (
          m,
        ) {
          if (m.id == optimisticMessage.id) {
            return m.copyWith(
              status: MessageStatus.error,
            );
          }
          return m;
        },
      ).toList();

      state = state.copyWith(
        messages: updatedMessages,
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
    if (text.isEmpty) {
      _typingDebounce?.cancel();
      _lastTypingSent = null;
      return;
    }

    final now = DateTime.now();
    // Throttle: Send immediately if first time or after a gap
    if (_lastTypingSent == null || now.difference(_lastTypingSent!) > const Duration(seconds: ChatConstants.typingIndicatorThrottleSeconds)) {
      _lastTypingSent = now;
      _sendTypingIndicator();
      _updateLastSeen();
    }

    // Debounce: Reset the "last sent" timestamp after 2 seconds of inactivity
    // so that the next keystroke triggers an immediate event again.
    _typingDebounce?.cancel();
    _typingDebounce = Timer(
      const Duration(
        seconds: ChatConstants.typingIndicatorDebounceSeconds,
      ),
      () {
        _lastTypingSent = null;
      },
    );
  }

  Future<void> ignoreReview({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required void Function() onSuccess,
  }) async {
    if (state.chat == null) return;

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      await repository.ignoreReview(
        chatId: state.chat!.id,
        receiverId: state.chat!
            .getOtherParty(
              state.currentUserId,
            )
            .id,
      );
      if (_isDisposed) return;

      state = state.copyWith(
        showReviewSection: false,
        isReviewIgnored: true,
        canRequestReview: false,
        hasReviewPending: false,
      );

      onSuccess();
    } catch (e) {
      await onFailure(
        e.toString(),
        DialogTypeEnum.error,
      );
    }
  }

  Future<void> requestReview({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required void Function() onSuccess,
  }) async {
    if (state.chat == null) return;

    state = state.copyWith(
      isRequestingReview: true,
    );

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      await repository.requestReview(
        chatId: state.chat!.id,
        receiverId: state.chat!
            .getOtherParty(
              state.currentUserId,
            )
            .id,
      );
      if (_isDisposed) return;

      state = state.copyWith(
        canRequestReview: false,
        isRequestingReview: false,
      );
      onSuccess();
    } catch (e) {
      if (_isDisposed) return;

      state = state.copyWith(
        isRequestingReview: false,
      );

      final errorString = e.toString();
      final displayMessage = errorString.contains('reviewRequestedAlready')
          ? ref.read(appLocalizationsProvider).reviewRequestedAlready
          : errorString.replaceAll('Exception: ', '');

      await onFailure(
        displayMessage,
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
    ) onFailure,
    required void Function() onSuccess,
  }) async {
    if (state.chat == null) return;

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      await repository.submitReview(
        chatId: state.chat!.id,
        receiverId: state.chat!.getOtherParty(state.currentUserId).id,
        rating: rating,
        comment: comment,
      );
      if (_isDisposed) return;

      state = state.copyWith(
        showReviewSection: false,
        hasReviewPending: false,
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

  void toggleReviewSection() {
    state = state.copyWith(
      showReviewSection: !state.showReviewSection,
    );
  }

  Future<void> deleteChat({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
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
      if (_isDisposed) return;
      onSuccess();
    } catch (e) {
      await onFailure(
        e.toString(),
        DialogTypeEnum.error,
      );
    }
  }

  Future<void> retryMessage({
    required ChatMessage message,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.chat == null) return;

    // Set message to loading again
    final loadingMessages = state.messages.map(
      (
        m,
      ) {
        if (m.id == message.id) {
          return m.copyWith(
            status: MessageStatus.loading,
          );
        }
        return m;
      },
    ).toList();

    state = state.copyWith(
      messages: loadingMessages,
    );

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      ChatMessage? sentMessage;

      if (message.type == ChatMessageType.text) {
        sentMessage = await repository.sendTextMessage(
          chatId: state.chat!.id,
          content: message.content,
        );
      } else if (message.type == ChatMessageType.image && message.imageUrl != null) {
        sentMessage = await repository.sendImageMessage(
          chatId: state.chat!.id,
          imagePath: message.imageUrl!,
        );
      }
      if (_isDisposed) return;

      if (sentMessage != null) {
        final updatedMessages = state.messages.map(
          (
            m,
          ) {
            if (m.id == message.id) {
              return sentMessage!.copyWith(
                status: MessageStatus.sent,
              );
            }
            return m;
          },
        ).toList();

        state = state.copyWith(
          messages: updatedMessages,
        );
      }
    } catch (e) {
      final errorMessages = state.messages.map(
        (
          m,
        ) {
          if (m.id == message.id) {
            return m.copyWith(
              status: MessageStatus.error,
            );
          }
          return m;
        },
      ).toList();

      state = state.copyWith(
        messages: errorMessages,
      );

      await onFailure(
        e.toString(),
        DialogTypeEnum.error,
      );
    }
  }

  ///endregion Events

  ///region Private Methods

  Future<void> blockUser({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required void Function() onSuccess,
  }) async {
    if (state.chat == null) return;

    state = state.copyWith(isBlockLoading: true);

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      final otherParty = state.chat!.getOtherParty(state.currentUserId);
      await repository.blockUser(
        userId: otherParty.id,
      );
      if (_isDisposed) return;

      state = state.copyWith(
        isBlockedByMe: true,
        isBlockLoading: false,
      );

      // Proactively update local auth user data to maintain consistency before next refresh
      final authService = ref.read(authServiceProvider);
      final currentUser = await authService.user;
      if (currentUser != null) {
        final updatedBlockedIds = List<int>.from(currentUser.blockedUserIds ?? []);
        if (!updatedBlockedIds.contains(otherParty.id)) {
          updatedBlockedIds.add(otherParty.id);
          await authService.saveAuthUserData(
            authUserData: currentUser.copyWith(blockedUserIds: updatedBlockedIds),
          );
        }
      }

      onSuccess();
    } catch (e) {
      state = state.copyWith(isBlockLoading: false);
      await onFailure(
        e.toString(),
        DialogTypeEnum.error,
      );
    }
  }

  Future<void> unblockUser({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required void Function() onSuccess,
  }) async {
    if (state.chat == null) return;

    state = state.copyWith(isBlockLoading: true);

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      final otherParty = state.chat!.getOtherParty(state.currentUserId);
      await repository.unblockUser(
        userId: otherParty.id,
      );
      if (_isDisposed) return;

      state = state.copyWith(
        isBlockedByMe: false,
        isBlockLoading: false,
      );

      // Proactively update local auth user data
      final authService = ref.read(authServiceProvider);
      final currentUser = await authService.user;
      if (currentUser != null) {
        final updatedBlockedIds = List<int>.from(currentUser.blockedUserIds ?? []);
        if (updatedBlockedIds.contains(otherParty.id)) {
          updatedBlockedIds.remove(otherParty.id);
          await authService.saveAuthUserData(
            authUserData: currentUser.copyWith(blockedUserIds: updatedBlockedIds),
          );
        }
      }

      onSuccess();
    } catch (e) {
      state = state.copyWith(isBlockLoading: false);
      await onFailure(
        e.toString(),
        DialogTypeEnum.error,
      );
    }
  }

  Future<void> fetchMoreMessages({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.chat == null || state.isLoadMoreLoading || !state.hasMoreMessages || state.messages.isEmpty) return;

    debugPrint('🔄 ChatDetailsController($hashCode): Fetching more messages before ID ${state.messages.last.id}');

    state = state.copyWith(
      isLoadMoreLoading: true,
    );

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );
      final lastMessageId = state.messages.last.id;
      final moreMessages = await repository.getChatMessagesGraphQL(
        chatId: state.chat!.id,
        lastMessageId: lastMessageId,
      );
      if (_isDisposed) return;

      debugPrint('📥 ChatDetailsController($hashCode): Fetched ${moreMessages.length} more messages');

      final updatedList = [
        ...state.messages,
        ...moreMessages,
      ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));

      state = state.copyWith(
        messages: updatedList,
        isLoadMoreLoading: false,
        hasMoreMessages: moreMessages.isNotEmpty,
      );
    } catch (e) {
      debugPrint('❌ ChatDetailsController($hashCode): Error fetching more messages: $e');
      state = state.copyWith(
        isLoadMoreLoading: false,
      );
      await onFailure(
        e.toString(),
        DialogTypeEnum.error,
      );
    }
  }

  Future<void> _connectToRealtime({
    required int chatId,
    required String authToken,
  }) async {
    final realtimeService = ref.read(
      realtimeServiceProvider,
    );

    try {
      // 💡 Listen for reconnects to recover missed messages
      await _connectionSubscription?.cancel();
      _connectionSubscription = realtimeService.connectionStatusStream.listen(
        (isConnected) {
          if (isConnected && !_isDisposed && state.chat != null) {
            debugPrint('🔄 ChatDetailsController($hashCode): Reconnected! Fetching missed messages...');
            _refreshChatDetails();
          }
        },
      );

      // 💡 Attach listener BEFORE subscribing to ensure no events are missed during initialization
      await _realtimeSubscription?.cancel();
      _realtimeSubscription = realtimeService.eventStream.listen(
        _handleRealtimeEvent,
      );

      if (!realtimeService.isConnected) {
        await realtimeService.connect(
          authToken: authToken,
        );
      }

      await realtimeService.subscribeToChat(
        chatId: chatId,
      );

      // We also need to subscribe to messaging to receive new messages (ChatMessageSent)
      if (state.currentUserId != 0) {
        await realtimeService.subscribeToMessaging(
          userId: state.currentUserId,
        );
      }
    } catch (exception) {
      debugPrint(
        'Error connecting to realtime: $exception',
      );
    }
  }

  void _handleRealtimeEvent(
    ChatRealtimeEvent event,
  ) {
    if (_isDisposed) return;
    debugPrint('📩 ChatDetailsController($hashCode): Received event ${event.type} for chatId ${event.chatId}');

    if (event.chatId != 0 && event.chatId != state.chat?.id) {
      debugPrint('🚫 ChatDetailsController($hashCode): Event chatId ${event.chatId} does not match current chat id ${state.chat?.id}');
      return;
    }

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
        _onChatDeleted?.call();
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
    // Other party typing
    if (event.senderId == state.currentUserId) {
      return;
    }

    // User is typing -> User is Online
    final otherParty = state.chat?.getOtherParty(state.currentUserId);
    final updatedOtherParty = otherParty?.copyWith(
      isOnline: true,
      lastSeenAt: null,
    );

    state = state.copyWith(
      chat: state.chat?.copyWith(
        sender: state.chat?.sender.id == otherParty?.id ? updatedOtherParty : state.chat?.sender,
        adUser: state.chat?.adUser.id == otherParty?.id ? updatedOtherParty : state.chat?.adUser,
      ),
      isOtherPartyTyping: true,
      isOtherPartyOnline: true,
      otherPartyLastSeenAt: null, // Online now
    );

    _incomingTypingTimer?.cancel();
    _incomingTypingTimer = Timer(
      const Duration(
        seconds: ChatConstants.incomingTypingTimeoutSeconds,
      ),
      () {
        // Typing stopped.
        // We do NOT forcefully set offline here immediately as they might still be reading.
        // However, to prevent "stuck" online if the backend is flaky with offline events,
        // we revert to the last known state or just remove the typing indicator.
        // Given the user request "Update in frontend accordingly", we will let the
        // backend `userOnlineStatusChanged` event handle the offline switch mostly.
        // BUT, since the user complained about stickiness, we can check if we should
        // downgrade them to "potentially" offline if no other signal confirms it?
        // For now, let's strictly follow the request: typing -> online.

        final otherPartyOnStop = state.chat?.getOtherParty(state.currentUserId);
        final lastSeenAtOnStop = DateTime.now();
        final updatedOtherPartyOnStop = otherPartyOnStop?.copyWith(
          isOnline: false,
          lastSeenAt: lastSeenAtOnStop.toIso8601String(),
        );

        state = state.copyWith(
          chat: state.chat?.copyWith(
            sender: state.chat?.sender.id == otherPartyOnStop?.id ? updatedOtherPartyOnStop : state.chat?.sender,
            adUser: state.chat?.adUser.id == otherPartyOnStop?.id ? updatedOtherPartyOnStop : state.chat?.adUser,
          ),
          isOtherPartyTyping: false,
          isOtherPartyOnline: false,
          otherPartyLastSeenAt: lastSeenAtOnStop,
        );
      },
    );
  }

  void _handleNewMessageEvent(
    ChatRealtimeEvent event,
  ) {
    debugPrint('📨 ChatDetailsController($hashCode): Handling New Message Event');
    if (event.payload == null) {
      debugPrint('⚠️ ChatDetailsController($hashCode): Payload is null, refetching...');
      // Fallback to fetch if no payload
      _refreshChatDetails();
      return;
    }

    try {
      final messageData = (event.payload!.containsKey('message') && event.payload!['message'] is Map)
          ? event.payload!['message']
          : (event.payload!.containsKey('chatMessage') && event.payload!['chatMessage'] is Map)
              ? event.payload!['chatMessage']
              : event.payload;

      final newMessage = ChatMessage.fromJson(
        Map<String, dynamic>.from(
          messageData as Map,
        ),
      );

      debugPrint('✅ ChatDetailsController($hashCode): Successfully parsed message ${newMessage.id}');

      // Strict check: Ensure the message belongs to THIS chat
      if (newMessage.chatId != state.chat!.id) {
        debugPrint('🚫 ChatDetailsController($hashCode): Message chatId ${newMessage.chatId} does not match current chat id ${state.chat!.id}');
        return;
      }

      // Deduplication: check if message already exists by ID or content (for optimistic matches)
      final existingIndex = state.messages.indexWhere(
        (m) => (m.id > 0 && m.id == newMessage.id) || (m.id < 0 && m.content == newMessage.content && m.senderId == state.currentUserId),
      );

      if (existingIndex != -1) {
        debugPrint('🔄 ChatDetailsController($hashCode): Message ${newMessage.id} already exists, updating it.');
        final updatedMessages = List<ChatMessage>.from(state.messages);
        updatedMessages[existingIndex] = newMessage;
        state = state.copyWith(
          messages: updatedMessages,
        );
        return;
      }

      debugPrint('📥 ChatDetailsController($hashCode): Adding new message ${newMessage.id} to list. Prev count: ${state.messages.length}');

      // Add to list and update last message
      final updatedList = [
        newMessage,
        ...state.messages,
      ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));

      state = state.copyWith(
        messages: updatedList,
        chat: state.chat?.copyWith(
          lastMessage: newMessage,
          updatedAt: DateTime.now(),
        ),
        isOtherPartyTyping: false,
      );

      // Mark as read if it's from others
      if (newMessage.senderId != state.currentUserId) {
        _markChatAsRead(
          chatId: state.chat!.id,
          receiverId: state.currentUserId,
        );

        // Send real-time read receipt to notify sender
        final realtimeService = ref.read(
          realtimeServiceProvider,
        );
        realtimeService.sendReadReceipt(
          chatId: state.chat!.id,
          receiverId: state.currentUserId,
        );
      }
    } catch (e) {
      debugPrint('❌ ChatDetailsController($hashCode): Error handling new message: $e');
      // Fallback to refetch
      _refreshChatDetails();
    }
  }

  void _handleMessageReadEvent(
    ChatRealtimeEvent event,
  ) {
    // If our messages were read by the other party
    if (event.senderId == state.currentUserId) return;

    // Update messages local state to show read ticks
    final updatedMessages = state.messages.map(
      (
        m,
      ) {
        if (m.senderId == state.currentUserId && !m.isRead) {
          return m.copyWith(
            readAt: DateTime.now(),
            status: MessageStatus.seen,
          );
        }
        return m;
      },
    ).toList();

    state = state.copyWith(
      messages: updatedMessages,
    );
  }

  void _handleUserOnlineStatusEvent(
    ChatRealtimeEvent event,
  ) {
    // If it's about the other party
    final otherParty = state.chat?.getOtherParty(state.currentUserId);
    if (event.senderId != otherParty?.id) return;

    final isOnline = event.payload?['isOnline'] as bool? ?? event.payload?['is_online'] as bool? ?? false;
    final lastSeenAt = event.payload?['lastSeenAt'] as String? ?? event.payload?['last_seen_at'] as String?;

    _updateOtherPartyOnlineStatus(
      isOnline: isOnline,
      lastSeenAt: lastSeenAt != null ? DateTime.tryParse(lastSeenAt) : null,
    );
  }

  void _updateOtherPartyOnlineStatus({
    required bool isOnline,
    DateTime? lastSeenAt,
  }) {
    final otherParty = state.chat?.getOtherParty(state.currentUserId);
    final updatedOtherParty = otherParty?.copyWith(
      isOnline: isOnline,
      lastSeenAt: lastSeenAt?.toIso8601String(),
    );

    state = state.copyWith(
      chat: state.chat?.copyWith(
        sender: state.chat?.sender.id == otherParty?.id ? updatedOtherParty : state.chat?.sender,
        adUser: state.chat?.adUser.id == otherParty?.id ? updatedOtherParty : state.chat?.adUser,
      ),
      isOtherPartyOnline: isOnline,
      otherPartyLastSeenAt: isOnline ? null : (lastSeenAt ?? DateTime.now()),
    );
  }

  void _handleReviewEvent(
    ChatRealtimeEvent event,
  ) {
    // Refresh the chat details to update review badges/section
    _refreshChatDetails();
  }

  Future<void> _sendTypingIndicator() async {
    if (state.chat == null) return;

    final realtimeService = ref.read(
      realtimeServiceProvider,
    );
    try {
      await realtimeService.sendTypingIndicator(
        chatId: state.chat!.id,
        senderId: state.currentUserId,
      );
    } catch (exception) {
      // Ignore errors for non-critical features
    }
  }

  Future<void> _refreshChatDetails() async {
    if (state.chat == null) return;

    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );

      final chats = await repository.fetchChatsGraphQL(
        currentUserId: state.currentUserId,
      );

      final chat = chats.firstWhere(
        (element) => element.id == state.chat!.id,
        orElse: () => throw Exception('Chat #${state.chat!.id} not found'),
      );
      if (_isDisposed) return;

      await _applyChatToState(chat);
    } catch (e) {
      debugPrint('Error refreshing chat details: $e');
    }
  }

  Future<void> _applyChatToState(
    Chat chat,
  ) async {
    final isVendor = state.currentUserId == chat.adUser.id;
    final isBuyer = state.currentUserId == chat.sender.id;

    var hasReviewPending = false;
    var canRequestReview = false;
    var canSubmitReview = false;

    if (isVendor) {
      final hasReviewed = chat.adPosterHasReviewedAlready;
      canSubmitReview = !hasReviewed;

      // Logic from Star Button for Vendor
      canRequestReview = !chat.chatInitiatorHasReviewedAlready && !chat.adPosterRequestedAReview;

      // Logic from Request Evaluation for Vendor
      hasReviewPending = chat.chatInitiatorHasReviewedAlready && !chat.adPosterHasReviewedAlready && chat.chatInitiatorRequestedAReview;
    } else if (isBuyer) {
      final hasReviewed = chat.chatInitiatorHasReviewedAlready;
      canSubmitReview = !hasReviewed;

      // Logic from Star Button for Buyer
      canRequestReview = !chat.chatInitiatorRequestedAReview &&
          chat.chatInitiatorHasReviewedAlready &&
          !chat.adPosterRequestedAReview &&
          !chat.adPosterHasReviewedAlready;

      // Logic from Request Evaluation  for Buyer
      hasReviewPending = !chat.chatInitiatorHasReviewedAlready && chat.adPosterRequestedAReview;
    }

    final otherParty = chat.getOtherParty(
      state.currentUserId,
    );

    // Source of truth for blocking based on user provided  logic:

    // 1. I blocked them: check our own blocked_users list (mapped to AuthUserData.blockedUserIds)
    // 2. They blocked me: check otherParty.blockedCurrentUser
    // 3. Mutual: both of above

    final authService = ref.read(
      authServiceProvider,
    );
    final currentUser = await authService.user;
    final blockedUserIds = currentUser?.blockedUserIds ?? [];

    final isBlockedByMe = blockedUserIds.contains(otherParty.id);
    final isBlockedByOther = otherParty.blockedCurrentUser;

    state = state.copyWith(
      chat: chat,
      // 💡 Merge chat.messages (from ChatController, includes new real-time messages)
      // with state.messages (full history already loaded). Deduplicate by id, newest first.
      messages: _mergeMessages(
        fresh: chat.messages,
        existing: state.messages,
      ),
      isLoading: false,
      canRequestReview: canRequestReview,
      hasReviewPending: hasReviewPending,
      showReviewSection: hasReviewPending,
      isOtherPartyOnline: (isBlockedByMe || isBlockedByOther)
          ? false
          : (_isOnlineByLastSeenAt(
                otherParty.lastSeenAt,
              ) ??
              false),
      otherPartyLastSeenAt: otherParty.lastSeenAt != null ? DateTime.tryParse(otherParty.lastSeenAt!) : null,
      isBlockedByMe: isBlockedByMe,
      isBlockedByOther: isBlockedByOther,
      canSubmitReview: canSubmitReview,
    );
  }

  Future<void> _updateLastSeen() async {
    try {
      final authService = ref.read(
        authServiceProvider,
      );
      await authService.updateLastSeenStatus();
    } catch (_) {
      // Ignore errors for background update
    }
  }

  bool? _isOnlineByLastSeenAt(String? lastSeenAt) {
    if (lastSeenAt.isNullOrEmpty) {
      return null;
    }

    final lastSeenAtDateTime = _parseStupidDateTime(
      lastSeenAt,
    );

    if (lastSeenAtDateTime == null) {
      return null;
    }

    final now = DateTime.now();

    final difference = now
        .difference(
          lastSeenAtDateTime,
        )
        .inSeconds;

    return difference.abs() <= UsersConstants.isOnlineTimeMarginSeconds;
  }

  DateTime? _parseStupidDateTime(
    String? dateTime,
  ) {
    if (dateTime.isNullOrEmpty) {
      return null;
    }

    try {
      if (dateTime!.contains('T')) {
        final format = DateFormat(
          "yyyy-MM-ddTHH:mm:ss.SSS",
        );
        return format.parse(
          dateTime,
        );
      } else {
        final format = DateFormat(
          "yyyy-MM-dd HH:mm:ss",
        );
        return format.parse(
          dateTime,
        );
      }
    } catch (e) {
      return null;
    }
  }

  /// Merges two message lists, deduplicating by id.
  /// Puts [fresh] messages on top (newest first), then appends any [existing]
  /// messages whose ids are not already covered. This way:
  /// - New real-time messages from [ChatController] are visible immediately on entry.
  /// - The full history already loaded into state is preserved.
  List<ChatMessage> _mergeMessages({
    required List<ChatMessage> fresh,
    required List<ChatMessage> existing,
  }) {
    if (fresh.isEmpty) return existing;
    if (existing.isEmpty) return fresh;

    final seenIds = <int>{};
    final merged = <ChatMessage>[];

    for (final msg in fresh) {
      if (seenIds.add(msg.id)) {
        merged.add(msg);
      }
    }

    for (final msg in existing) {
      if (seenIds.add(msg.id)) {
        merged.add(msg);
      }
    }

    // Sort messages newest first
    merged.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return merged;
  }

  ///endregion Private Methods

  ///region Timer Methods

  void _startStatusRefreshTimer() {
    _statusRefreshTimer?.cancel();
    _statusRefreshTimer = Timer.periodic(
      const Duration(
        seconds: 10,
      ),
      (
        timer,
      ) {
        if (_isDisposed) {
          timer.cancel();
          return;
        }
        _refreshOnlineStatus();
      },
    );
  }

  void _refreshOnlineStatus() {
    final chat = state.chat;
    if (chat == null) return;

    if (state.isBlocked) {
      if (state.isOtherPartyOnline) {
        state = state.copyWith(
          isOtherPartyOnline: false,
        );
      }
      return;
    }

    final otherParty = chat.getOtherParty(
      state.currentUserId,
    );
    final isOnline = _isOnlineByLastSeenAt(
          otherParty.lastSeenAt,
        ) ??
        false;

    if (isOnline != state.isOtherPartyOnline) {
      state = state.copyWith(
        isOtherPartyOnline: isOnline,
      );
    }
  }

  ///endregion Timer Methods
}
