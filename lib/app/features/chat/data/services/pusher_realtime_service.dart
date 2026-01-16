import 'dart:async';

import 'package:ads_mah_mobile/app/features/chat/domain/services/i_realtime_service.dart';
import 'package:pusher_reverb_flutter/pusher_reverb_flutter.dart';

class PusherRealtimeService implements IRealtimeService {
  ReverbClient? _client;

  StreamSubscription<ConnectionState>? _connectionSub;

  final StreamController<ChatRealtimeEvent> _eventController = StreamController<ChatRealtimeEvent>.broadcast();

  final StreamController<bool> _connectionController = StreamController<bool>.broadcast();

  final String _host;
  final int _port;
  final String _appKey;

  final bool _useTLS;
  final String _authEndpoint;

  PusherRealtimeService({
    required String host,
    required int port,
    required String appKey,
    required String authEndpoint,
    bool useTLS = false,
  })  : _host = host,
        _port = port,
        _appKey = appKey,
        _authEndpoint = authEndpoint,
        _useTLS = useTLS;

  @override
  bool get isConnected => (_client?.connectionState ?? ConnectionState.disconnected) == ConnectionState.connected;

  @override
  Stream<bool> get connectionStatusStream => _connectionController.stream;

  @override
  Stream<ChatRealtimeEvent> get eventStream => _eventController.stream;

  @override
  Future<void> connect({
    required String authToken,
  }) async {
    await disconnect();

    final client = ReverbClient.instance(
      host: _host,
      port: _port,
      appKey: _appKey,
      useTLS: _useTLS,
      authEndpoint: _authEndpoint,
      authorizer: (
        String channelName,
        String socketId,
      ) async {
        return {
          'Authorization': 'Bearer $authToken',
        };
      },
    );

    _client = client;

    _connectionSub = client.onConnectionStateChange.listen(
      (
        state,
      ) {
        _connectionController.add(
          state == ConnectionState.connected,
        );
      },
    );

    await client.connect();

    // Wait for connection to be established
    await _waitForConnection();
  }

  Future<void> _waitForConnection({
    Duration timeout = const Duration(
      seconds: 10,
    ),
  }) async {
    final client = _client;
    if (client == null) return;

    if (client.connectionState == ConnectionState.connected) {
      return;
    }

    final completer = Completer<void>();
    late StreamSubscription<ConnectionState> subscription;
    Timer? timeoutTimer;

    subscription = client.onConnectionStateChange.listen(
      (
        state,
      ) {
        if (state == ConnectionState.connected) {
          timeoutTimer?.cancel();
          subscription.cancel();
          if (!completer.isCompleted) {
            completer.complete();
          }
        }
      },
    );

    timeoutTimer = Timer(
      timeout,
      () {
        subscription.cancel();
        if (!completer.isCompleted) {
          completer.completeError(
            TimeoutException(
              'Connection timeout after ${timeout.inSeconds} seconds',
            ),
          );
        }
      },
    );

    try {
      await completer.future;
    } catch (e) {
      // Connection failed or timed out
      rethrow;
    }
  }

  @override
  Future<void> disconnect() async {
    await _connectionSub?.cancel();
    _connectionSub = null;

    _client?.disconnect();
    _client = null;

    if (!_connectionController.isClosed) {
      _connectionController.add(
        false,
      );
    }
  }

  @override
  Future<void> subscribeToChat({
    required int chatId,
  }) async {
    final client = _client;
    if (client == null) return;

    // Ensure we're connected before subscribing
    if (client.connectionState != ConnectionState.connected) {
      await _waitForConnection();
    }

    final channelName = 'private-Chat.$chatId';

    final channel = client.subscribeToPrivateChannel(
      channelName,
    );

    // ✅ Listen to server-broadcast events
    channel.on('ChatTyping').listen(
          (
            event,
          ) =>
              _handleTyping(
            event,
            chatId,
          ),
        );
    channel.on('ChatRead').listen(
          (
            event,
          ) =>
              _handleRead(
            event,
            chatId,
          ),
        );

    // ✅ Listen to client-whisper events (prefixed with client- by Laravel Echo)
    channel.on('client-typing').listen(
          (
            event,
          ) =>
              _handleTyping(
            event,
            chatId,
          ),
        );
    channel.on('client-chatRead').listen(
          (
            event,
          ) =>
              _handleRead(
            event,
            chatId,
          ),
        );
  }

  void _handleTyping(
    ChannelEvent event,
    int chatId,
  ) {
    final data = event.data;
    _eventController.add(
      ChatRealtimeEvent(
        type: ChatRealtimeEventType.typing,
        chatId: chatId,
        senderId: (data is Map) ? (data['senderId'] as int? ?? data['sender_id'] as int?) : null,
        payload: data is Map<String, dynamic> ? data : null,
      ),
    );
  }

  void _handleRead(
    ChannelEvent event,
    int chatId,
  ) {
    final data = event.data;
    _eventController.add(
      ChatRealtimeEvent(
        type: ChatRealtimeEventType.messageRead,
        chatId: chatId,
        senderId: (data is Map) ? (data['receiverId'] as int? ?? data['receiver_id'] as int?) : null,
        payload: data is Map<String, dynamic> ? data : null,
      ),
    );
  }

  @override
  Future<void> unsubscribeFromChat({
    required int chatId,
  }) async {
    final client = _client;
    if (client == null) return;

    client.unsubscribeFromChannel(
      'private-Chat.$chatId',
    );
  }

  @override
  Future<void> subscribeToMessaging({
    required int userId,
  }) async {
    final client = _client;
    if (client == null) return;

    // Ensure we're connected before subscribing
    if (client.connectionState != ConnectionState.connected) {
      await _waitForConnection();
    }

    final channel = client.subscribeToPrivateChannel(
      'private-Messaging.$userId',
    );

    channel.on('ChatMessageSent').listen(
      (
        event,
      ) {
        final data = event.data;

        final chatId = (data is Map) ? ((data['chatId'] as int?) ?? (data['chat_id'] as int?) ?? 0) : 0;

        _eventController.add(
          ChatRealtimeEvent(
            type: ChatRealtimeEventType.messageSent,
            chatId: chatId,
            senderId: (data is Map) ? ((data['senderId'] as int?) ?? (data['sender_id'] as int?)) : null,
            payload: data,
          ),
        );
      },
    );

    channel.on('ChatDeleted').listen(
      (
        event,
      ) {
        final data = event.data;

        final chatId = (data is Map) ? ((data['chatId'] as int?) ?? (data['chat_id'] as int?) ?? 0) : 0;

        _eventController.add(
          ChatRealtimeEvent(
            type: ChatRealtimeEventType.chatDeleted,
            chatId: chatId,
            senderId: null,
            payload: data,
          ),
        );
      },
    );
  }

  @override
  Future<void> unsubscribeFromMessaging({
    required int userId,
  }) async {
    final client = _client;
    if (client == null) return;

    client.unsubscribeFromChannel(
      'private-Messaging.$userId',
    );
  }

  @override
  Future<void> sendTypingIndicator({
    required int chatId,
    required int senderId,
  }) async {
    // ❗ This package doesn't provide whisper/client-event APIs in its public Channel interface.
    // Implement typing as a normal broadcast from your backend (recommended),
    // or switch to a client that supports client-events/whispers.
    throw UnsupportedError(
      'Typing indicator via whisper is not supported by pusher_reverb_flutter. '
      'Broadcast a server event (e.g. ChatTyping) instead.',
    );
  }

  @override
  Future<void> sendReadReceipt({
    required int chatId,
    required int receiverId,
  }) async {
    throw UnsupportedError(
      'Read receipt via whisper is not supported by pusher_reverb_flutter. '
      'Broadcast a server event (e.g. ChatRead) instead.',
    );
  }

  void dispose() {
    _eventController.close();
    _connectionController.close();
    disconnect();
  }
}
