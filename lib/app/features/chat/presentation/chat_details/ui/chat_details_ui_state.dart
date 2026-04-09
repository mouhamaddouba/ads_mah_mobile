import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat_message.dart';
import 'package:flutter/material.dart';

/// UI state for the chat details screen.
@immutable
class ChatDetailsUiState {
  final bool isLoading;
  final bool isSendingMessage;
  final Chat? chat;
  final List<ChatMessage> messages;
  final String? errorMessage;
  final bool isOtherPartyTyping;
  final bool isOtherPartyOnline;
  final DateTime? otherPartyLastSeenAt;
  final bool showReviewSection;
  final bool canRequestReview;
  final bool hasReviewPending;
  final bool isReviewIgnored;
  final int currentUserId;
  final bool isLoadMoreLoading;
  final bool hasMoreMessages;
  final bool isBlockedByMe;
  final bool isBlockedByOther;
  final bool isBlockLoading;
  final bool canSubmitReview;
  final bool isRequestingReview;
  final DateTime lastStatusUpdateAt;

  const ChatDetailsUiState({
    required this.isLoading,
    required this.isSendingMessage,
    required this.chat,
    required this.messages,
    required this.errorMessage,
    required this.isOtherPartyTyping,
    required this.isOtherPartyOnline,
    required this.otherPartyLastSeenAt,
    required this.showReviewSection,
    required this.canRequestReview,
    required this.hasReviewPending,
    required this.isReviewIgnored,
    required this.currentUserId,
    required this.isLoadMoreLoading,
    required this.hasMoreMessages,
    required this.isBlockedByMe,
    required this.isBlockedByOther,
    required this.isBlockLoading,
    required this.canSubmitReview,
    required this.isRequestingReview,
    required this.lastStatusUpdateAt,
  });

  ChatDetailsUiState.initial()
      : this(
          isLoading: false,
          isSendingMessage: false,
          chat: null,
          messages: const [],
          errorMessage: null,
          isOtherPartyTyping: false,
          isOtherPartyOnline: false,
          otherPartyLastSeenAt: null,
          showReviewSection: false,
          canRequestReview: false,
          hasReviewPending: false,
          isReviewIgnored: false,
          currentUserId: 0,
          isLoadMoreLoading: false,
          hasMoreMessages: true,
          isBlockedByMe: false,
          isBlockedByOther: false,
          isBlockLoading: false,
          canSubmitReview: false,
          isRequestingReview: false,
          lastStatusUpdateAt: DateTime.fromMillisecondsSinceEpoch(0),
        );

  bool get hasMessages => messages.isNotEmpty;

  bool get isEffectiveOnline => isOtherPartyOnline || isOtherPartyTyping;

  bool get isBlocked => isBlockedByMe || isBlockedByOther;

  /// Groups messages by date for section headers.
  Map<DateTime, List<ChatMessage>> get messagesByDate {
    final Map<DateTime, List<ChatMessage>> grouped = {};
    for (final message in messages) {
      final dateOnly = DateTime(
        message.createdAt.year,
        message.createdAt.month,
        message.createdAt.day,
      );
      grouped
          .putIfAbsent(
            dateOnly,
            () => [],
          )
          .add(
            message,
          );
    }
    return grouped;
  }

  ChatDetailsUiState copyWith({
    bool? isLoading,
    bool? isSendingMessage,
    Chat? chat,
    List<ChatMessage>? messages,
    String? errorMessage,
    bool? isOtherPartyTyping,
    bool? isOtherPartyOnline,
    DateTime? otherPartyLastSeenAt,
    bool? showReviewSection,
    bool? canRequestReview,
    bool? hasReviewPending,
    bool? isReviewIgnored,
    int? currentUserId,
    bool? isLoadMoreLoading,
    bool? hasMoreMessages,
    bool? isBlockedByMe,
    bool? isBlockedByOther,
    bool? isBlockLoading,
    bool? canSubmitReview,
    bool? isRequestingReview,
    DateTime? lastStatusUpdateAt,
  }) =>
      ChatDetailsUiState(
        isLoading: isLoading ?? this.isLoading,
        isSendingMessage: isSendingMessage ?? this.isSendingMessage,
        chat: chat ?? this.chat,
        messages: messages ?? this.messages,
        errorMessage: errorMessage,
        isOtherPartyTyping: isOtherPartyTyping ?? this.isOtherPartyTyping,
        isOtherPartyOnline: isOtherPartyOnline ?? this.isOtherPartyOnline,
        otherPartyLastSeenAt: otherPartyLastSeenAt ?? this.otherPartyLastSeenAt,
        showReviewSection: showReviewSection ?? this.showReviewSection,
        canRequestReview: canRequestReview ?? this.canRequestReview,
        hasReviewPending: hasReviewPending ?? this.hasReviewPending,
        isReviewIgnored: isReviewIgnored ?? this.isReviewIgnored,
        currentUserId: currentUserId ?? this.currentUserId,
        isLoadMoreLoading: isLoadMoreLoading ?? this.isLoadMoreLoading,
        hasMoreMessages: hasMoreMessages ?? this.hasMoreMessages,
        isBlockedByMe: isBlockedByMe ?? this.isBlockedByMe,
        isBlockedByOther: isBlockedByOther ?? this.isBlockedByOther,
        isBlockLoading: isBlockLoading ?? this.isBlockLoading,
        canSubmitReview: canSubmitReview ?? this.canSubmitReview,
        isRequestingReview: isRequestingReview ?? this.isRequestingReview,
        lastStatusUpdateAt: lastStatusUpdateAt ?? this.lastStatusUpdateAt,
      );
}
