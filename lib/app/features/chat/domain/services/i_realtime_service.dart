/// Represents realtime events in the chat system.
/// This is protocol-agnostic to allow switching between WebSockets, SignalR, etc.
enum ChatRealtimeEventType {
  typing,
  messageSent,
  messageRead,
  chatDeleted,
  userOnlineStatusChanged,
  reviewRequested,
  reviewSubmitted,
  reviewIgnored,
}

/// Represents a realtime event payload.
class ChatRealtimeEvent {
  final ChatRealtimeEventType type;
  final int chatId;
  final int? senderId;
  final Map<String, dynamic>? payload;

  const ChatRealtimeEvent({
    required this.type,
    required this.chatId,
    required this.senderId,
    this.payload,
  });
}

/// Abstract interface for realtime chat services.
/// This interface is protocol-agnostic and can be implemented
/// using WebSockets (Pusher/Reverb), SignalR, or any other protocol.
abstract class IRealtimeService {
  /// Connects to the realtime server.
  Future<void> connect({
    required String authToken,
  });

  /// Disconnects from the realtime server.
  Future<void> disconnect();

  /// Returns the current connection status.
  bool get isConnected;

  /// Stream of connection status changes.
  Stream<bool> get connectionStatusStream;

  /// Subscribes to a specific chat channel for realtime events.
  Future<void> subscribeToChat({
    required int chatId,
  });

  /// Unsubscribes from a specific chat channel.
  Future<void> unsubscribeFromChat({
    required int chatId,
  });

  /// Subscribes to messaging events for the current user.
  Future<void> subscribeToMessaging({
    required int userId,
  });

  /// Unsubscribes from messaging events.
  Future<void> unsubscribeFromMessaging({
    required int userId,
  });

  /// Stream of realtime events.
  Stream<ChatRealtimeEvent> get eventStream;

  /// Sends a typing indicator to the other party.
  Future<void> sendTypingIndicator({
    required int chatId,
    required int senderId,
  });

  /// Sends a read receipt to the other party.
  Future<void> sendReadReceipt({
    required int chatId,
    required int receiverId,
  });

  /// Sends a client-side whisper event to the channel.
  Future<void> whisper({
    required String channelName,
    required String eventName,
    required Map<String, dynamic> data,
  });
}
