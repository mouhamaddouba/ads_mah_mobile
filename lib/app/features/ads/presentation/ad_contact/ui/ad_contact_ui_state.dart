import 'package:flutter/material.dart';

import '../../../../auth/domain/entities/auth_user_data.dart';
import '../../../../chat/domain/entities/chat.dart';
import '../../../domain/entities/ad.dart';

@immutable
class AdContactUiState {
  final Ad ad;
  final AuthUserData? currentUser;
  final String message;
  final bool isSending;
  final Chat? existingChat;

  const AdContactUiState({
    required this.ad,
    required this.currentUser,
    required this.message,
    required this.isSending,
    this.existingChat,
  });

  factory AdContactUiState.defaultObj({
    required Ad ad,
  }) =>
      AdContactUiState(
        ad: ad,
        currentUser: null,
        message: '',
        isSending: false,
        existingChat: null,
      );

  AdContactUiState copyWith({
    Ad? ad,
    AuthUserData? currentUser,
    String? message,
    bool? isSending,
    Chat? existingChat,
  }) =>
      AdContactUiState(
        ad: ad ?? this.ad,
        currentUser: currentUser ?? this.currentUser,
        message: message ?? this.message,
        isSending: isSending ?? this.isSending,
        existingChat: existingChat ?? this.existingChat,
      );
}
