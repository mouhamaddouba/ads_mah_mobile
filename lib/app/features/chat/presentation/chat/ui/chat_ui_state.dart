import 'package:flutter/material.dart';

import '../../../domain/entities/chat.dart';

/// UI state for the chat list screen.
@immutable
class ChatUiState {
  final bool isLoading;
  final bool isRefreshing;
  final List<Chat> chats;
  final String? errorMessage;
  final bool isConnectedToRealtime;

  const ChatUiState({
    required this.isLoading,
    required this.isRefreshing,
    required this.chats,
    required this.errorMessage,
    required this.isConnectedToRealtime,
  });

  const ChatUiState.initial()
      : this(
          isLoading: false,
          isRefreshing: false,
          chats: const [],
          errorMessage: null,
          isConnectedToRealtime: false,
        );

  bool get hasChats => chats.isNotEmpty;

  ChatUiState copyWith({
    bool? isLoading,
    bool? isRefreshing,
    List<Chat>? chats,
    String? errorMessage,
    bool? isConnectedToRealtime,
  }) =>
      ChatUiState(
        isLoading: isLoading ?? this.isLoading,
        isRefreshing: isRefreshing ?? this.isRefreshing,
        chats: chats ?? this.chats,
        errorMessage: errorMessage,
        isConnectedToRealtime:
            isConnectedToRealtime ?? this.isConnectedToRealtime,
      );
}
