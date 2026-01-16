import 'dart:async';

import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/services/i_realtime_service.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/chat_repository_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/realtime_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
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
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final authService = ref.read(
      authServiceProvider,
    );
    final user = await authService.user;
    state = state.copyWith(
      currentUserId: user?.id,
    );

    await _fetchChatDetails(
      chatId: chatId,
      onFailure: onFailure,
    );
    if (state.chat != null) {
      await _markChatAsRead(
        chatId: chatId,
        receiverId: state.chat!.getOtherParty(user?.id ?? 0).id,
      );
    }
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
    ) onFailure,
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
    ) onFailure,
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
    ) onFailure,
  }) async {
    try {
      final repository = ref.read(
        chatRepositoryProvider,
      );

      // Use GraphQL version to get full info and address "fill info" request
      final chats = await repository.fetchChatsGraphQL();

      final chat = chats.firstWhere(
        (
          element,
        ) =>
            element.id == chatId,
        orElse: () => throw Exception(
          'Chat #$chatId not found',
        ),
      );

      final otherParty = chat.getOtherParty(
        state.currentUserId,
      );

      state = state.copyWith(
        chat: chat,
        messages: chat.messages,
        isLoading: false,
        canRequestReview: chat.canRequestReview,
        showReviewSection: chat.hasReviewPending,
        isOtherPartyOnline: otherParty.isOnline,
        otherPartyLastSeenAt: otherParty.lastSeenAt != null
            ? DateTime.tryParse(
                otherParty.lastSeenAt!,
              )
            : null,
      );
    } catch (exception, stackTrace) {
      debugPrint('Error fetching chat details: $exception');
      debugPrint('Stack trace: $stackTrace');

      await onFailure(
        'حدث خطأ أثناء تحميل تفاصيل المحادثة: ${exception.toString()}',
        DialogTypeEnum.error,
      );

      state = state.copyWith(
        isLoading: false,
        errorMessage: exception.toString(),
      );
    }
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
