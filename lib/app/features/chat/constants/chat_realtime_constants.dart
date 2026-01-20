class ChatRealtimeConstants {
  // Channel Prefixes
  static const String chatChannelPrefix = 'private-Chat.';
  static const String messagingChannelPrefix = 'private-Messaging.';

  // Event Names (Short)
  static const String eventTyping = 'ChatTyping';
  static const String eventRead = 'ChatRead';
  static const String eventMessageSent = 'ChatMessageSent';
  static const String eventChatDeleted = 'ChatDeleted';
  static const String eventReviewRequested = 'ReviewRequested';
  static const String eventReviewSubmitted = 'ReviewSubmitted';
  static const String eventReviewIgnored = 'ReviewIgnored';
  static const String eventUserOnlineStatus = 'UserOnlineStatusChanged';

  // Event Names (Namespaced - Laravel fallback)
  static const String nsEventTyping = 'App\\Events\\ChatTyping';
  static const String nsEventRead = 'App\\Events\\ChatRead';
  static const String nsEventMessageSent = 'App\\Events\\ChatMessageSent';
  static const String nsEventChatDeleted = 'App\\Events\\ChatDeleted';
  static const String nsEventReviewRequested = 'App\\Events\\ReviewRequested';
  static const String nsEventReviewSubmitted = 'App\\Events\\ReviewSubmitted';
  static const String nsEventReviewIgnored = 'App\\Events\\ReviewIgnored';
  static const String nsEventUserOnlineStatus = 'App\\Events\\UserOnlineStatusChanged';

  // Client (Whisper) Event Names
  static const String whisperTyping = 'client-typing';
  static const String whisperChatRead = 'client-chatRead';

  // Helper methods for dynamic names
  static String getChatChannel(int chatId) => '$chatChannelPrefix$chatId';
  static String getMessagingChannel(int userId) => '$messagingChannelPrefix$userId';
}
