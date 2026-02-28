import 'package:flutter/material.dart';

import '../../../domain/entities/chat.dart';

/// UI state for the chat list screen.
@immutable
class ChatUiState {
  final bool isLoading;
  final bool isRefreshing;
  final bool isLoadMoreLoading;
  final bool hasMoreChats;
  final List<Chat> chats;
  final String? errorMessage;
  final bool isSelectionMode;
  final Set<int> selectedChatIds;
  final bool isConnectedToRealtime;
  final int currentUserId;

  const ChatUiState({
    required this.isLoading,
    required this.isRefreshing,
    required this.isLoadMoreLoading,
    required this.hasMoreChats,
    required this.chats,
    required this.errorMessage,
    required this.isConnectedToRealtime,
    required this.currentUserId,
    this.isSelectionMode = false,
    this.selectedChatIds = const {},
  });

  const ChatUiState.initial()
      : this(
          isLoading: false,
          isRefreshing: false,
          isLoadMoreLoading: false,
          hasMoreChats: true,
          chats: const [],
          errorMessage: null,
          isConnectedToRealtime: false,
          currentUserId: 0,
          isSelectionMode: false,
          selectedChatIds: const {},
        );

  bool get hasChats => chats.isNotEmpty;

  int get totalUnreadCount => chats.fold(
        0,
        (
          previousValue,
          element,
        ) =>
            previousValue + element.unreadCount,
      );

  bool get hasSelection => selectedChatIds.isNotEmpty;

  bool get isAllSelected => chats.isNotEmpty && selectedChatIds.length == chats.length;

  ChatUiState copyWith({
    bool? isLoading,
    bool? isRefreshing,
    bool? isLoadMoreLoading,
    bool? hasMoreChats,
    List<Chat>? chats,
    String? errorMessage,
    bool? isConnectedToRealtime,
    int? currentUserId,
    bool? isSelectionMode,
    Set<int>? selectedChatIds,
  }) =>
      ChatUiState(
        isLoading: isLoading ?? this.isLoading,
        isRefreshing: isRefreshing ?? this.isRefreshing,
        isLoadMoreLoading: isLoadMoreLoading ?? this.isLoadMoreLoading,
        hasMoreChats: hasMoreChats ?? this.hasMoreChats,
        chats: chats ?? this.chats,
        errorMessage: errorMessage,
        isConnectedToRealtime: isConnectedToRealtime ?? this.isConnectedToRealtime,
        currentUserId: currentUserId ?? this.currentUserId,
        isSelectionMode: isSelectionMode ?? this.isSelectionMode,
        selectedChatIds: selectedChatIds ?? this.selectedChatIds,
      );
}
