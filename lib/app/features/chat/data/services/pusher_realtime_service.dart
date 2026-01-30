import 'dart:async';
import 'dart:convert';

import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/chat/constants/chat_realtime_constants.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/services/i_realtime_service.dart';
import 'package:ads_mah_mobile/app/graph_ql/chat/graph_ql_chat_mutations.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service.dart';
import 'package:flutter/foundation.dart';
import 'package:pusher_reverb_flutter/pusher_reverb_flutter.dart';
import '../../constants/chat_constants.dart';

class PusherRealtimeService implements IRealtimeService {
  static String? _latestAuthToken;

  ReverbClient? _client;

  StreamSubscription<ConnectionState>? _connectionSub;

  final StreamController<ChatRealtimeEvent> _eventController = StreamController<ChatRealtimeEvent>.broadcast();

  final StreamController<bool> _connectionController = StreamController<bool>.broadcast();

  final GraphQLService graphQLService;

  /// ChannelName -> subscription that logs ALL events (channel.stream)
  final Map<String, StreamSubscription<dynamic>> _channelAllEventSubs = {};

  /// ChannelName -> list of specific event subscriptions (channel.on('X'))
  final Map<String, List<StreamSubscription<dynamic>>> _channelEventSubs = {};

  PusherRealtimeService({
    required this.graphQLService,
  });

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
    _latestAuthToken = authToken;

    await disconnect();

    // FORCE RESET: ReverbClient is a singleton.
    // ignore: invalid_use_of_visible_for_testing_member
    ReverbClient.resetInstance();

    final client = ReverbClient.instance(
      host: AppUrls.reverbHost,
      port: AppUrls.reverbPort,
      appKey: AppUrls.reverbAppKey,
      authEndpoint: AppUrls.reverbAuthEndpoint,
      useTLS: AppUrls.reverbScheme == 'https',
      authorizer: (
        String channelName,
        String socketId,
      ) async {
        debugPrint(
          '🔐 Reverb Authorizing: $channelName (Socket: $socketId)',
        );

        return {
          'Authorization': 'Bearer ${_latestAuthToken ?? authToken}',
        };
      },
    );

    _client = client;

    _connectionSub = client.onConnectionStateChange.listen(
      (state) {
        _connectionController.add(
          state == ConnectionState.connected,
        );
      },
    );

    try {
      await client.connect();
      await _waitForConnection();

      debugPrint(
        '✅ Reverb Connected successfully',
      );
    } catch (e) {
      debugPrint(
        '❌ Reverb Connection failed: $e',
      );
      rethrow;
    }
  }

  Future<void> _waitForConnection({
    Duration timeout = const Duration(
      seconds: ChatConstants.realtimeConnectionTimeoutSeconds,
    ),
  }) async {
    final client = _client;
    if (client == null) {
      return;
    }

    if (client.connectionState == ConnectionState.connected) {
      return;
    }

    final completer = Completer<void>();
    late StreamSubscription<ConnectionState> subscription;
    Timer? timeoutTimer;

    subscription = client.onConnectionStateChange.listen(
      (state) {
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

    await completer.future;
  }

  @override
  Future<void> disconnect() async {
    await _connectionSub?.cancel();
    _connectionSub = null;

    await _cancelAllChannelListeners();

    try {
      _client?.disconnect();
    } catch (e) {
      debugPrint(
        '⚠️ Reverb disconnect warning: $e',
      );
    }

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
    if (client == null) {
      return;
    }

    if (client.connectionState != ConnectionState.connected) {
      await _waitForConnection();
    }

    final channelName = ChatRealtimeConstants.getChatChannel(chatId);

    // 💡 Avoid double-subscribing and clearing if already listening
    if (_channelEventSubs.containsKey(channelName) && _channelEventSubs[channelName]!.isNotEmpty) {
      return;
    }

    await _cancelChannelListeners(
      channelName: channelName,
    );

    final channel = client.subscribeToPrivateChannel(
      channelName,
    );

    _attachRawLogger(
      channelName: channelName,
      channel: channel,
    );

    final subs = <StreamSubscription<dynamic>>[];

    void handleTyping(event) {
      final data = _extractData(event.data);
      _handleTyping(data, chatId);
    }

    void handleRead(event) {
      final data = _extractData(event.data);
      _handleRead(data, chatId);
    }

    // ✅ Listen to server-broadcast events (both short and namespaced)
    subs.add(channel.on(ChatRealtimeConstants.eventTyping).listen(handleTyping));
    subs.add(channel.on(ChatRealtimeConstants.nsEventTyping).listen(handleTyping));

    subs.add(channel.on(ChatRealtimeConstants.eventRead).listen(handleRead));
    subs.add(channel.on(ChatRealtimeConstants.nsEventRead).listen(handleRead));

    // ✅ Listen to client-whisper events
    subs.add(channel.on(ChatRealtimeConstants.whisperTyping).listen(handleTyping));
    subs.add(channel.on(ChatRealtimeConstants.whisperChatRead).listen(handleRead));

    _channelEventSubs[channelName] = subs;
  }

  @override
  Future<void> unsubscribeFromChat({
    required int chatId,
  }) async {
    final client = _client;
    if (client == null) {
      return;
    }

    final channelName = ChatRealtimeConstants.getChatChannel(chatId);

    // 💡 Avoid clearing listeners if already subscribed (shared between controllers)
    if (_channelEventSubs.containsKey(channelName) && _channelEventSubs[channelName]!.isNotEmpty) {
      debugPrint('ℹ️ Reverb: Already subscribed to chat channel $channelName, skipping listener re-attach');
      return;
    }

    await _cancelChannelListeners(
      channelName: channelName,
    );

    client.unsubscribeFromChannel(
      channelName,
    );
  }

  @override
  Future<void> subscribeToMessaging({
    required int userId,
  }) async {
    final client = _client;
    if (client == null) {
      return;
    }

    if (client.connectionState != ConnectionState.connected) {
      await _waitForConnection();
    }

    final channelName = ChatRealtimeConstants.getMessagingChannel(userId);

    // 💡 Check if already subscribed with listeners to avoid clearing them
    // This allows ChatController (global) and ChatDetailsController (local) to share
    if (_channelEventSubs.containsKey(channelName) && _channelEventSubs[channelName]!.isNotEmpty) {
      debugPrint('ℹ️ Reverb: Already subscribed to messaging channel $channelName, skipping listener re-attach');
      return;
    }

    await _cancelChannelListeners(
      channelName: channelName,
    );

    final channel = client.subscribeToPrivateChannel(
      channelName,
    );

    _attachRawLogger(
      channelName: channelName,
      channel: channel,
    );

    final subs = <StreamSubscription<dynamic>>[];

    void handleMessageSent(event) {
      final data = _extractData(event.data);
      debugPrint('🔔 Reverb Event [ChatMessageSent]: $data');

      // Robust chatId extraction for namespaced events where it might be nested
      // Laravel often nests the actual object under its name or 'message'
      final messageData = (data != null && data.containsKey('message') && data['message'] is Map)
          ? data['message']
          : (data != null && data.containsKey('chatMessage') && data['chatMessage'] is Map)
              ? data['chatMessage']
              : data;

      final chatId = (data != null)
          ? _extractInt(data['chatId'] ?? data['chat_id'] ?? (messageData != null ? (messageData['chatId'] ?? messageData['chat_id']) : null))
          : 0;

      _eventController.add(
        ChatRealtimeEvent(
          type: ChatRealtimeEventType.messageSent,
          chatId: chatId,
          senderId: data != null
              ? _extractInt(data['senderId'] ??
                  data['sender_id'] ??
                  (messageData != null
                      ? (messageData['senderId'] ?? messageData['sender_id'] ?? (messageData['sender'] is Map ? messageData['sender']['id'] : null))
                      : null))
              : null,
          payload: data,
        ),
      );
    }

    void handleChatDeleted(event) {
      final data = _extractData(event.data);
      final chatId = data != null ? _extractInt(data['chatId'] ?? data['chat_id']) : 0;
      _eventController.add(ChatRealtimeEvent(type: ChatRealtimeEventType.chatDeleted, chatId: chatId, senderId: null, payload: data));
    }

    void handleReviewRequested(event) {
      final data = _extractData(event.data);
      final chatId = data != null ? _extractInt(data['chatId'] ?? data['chat_id']) : 0;
      _eventController.add(ChatRealtimeEvent(
          type: ChatRealtimeEventType.reviewRequested,
          chatId: chatId,
          senderId: data != null ? _extractInt(data['senderId'] ?? data['sender_id']) : null,
          payload: data));
    }

    void handleReviewSubmitted(event) {
      final data = _extractData(event.data);
      final chatId = data != null ? _extractInt(data['chatId'] ?? data['chat_id']) : 0;
      _eventController.add(ChatRealtimeEvent(
          type: ChatRealtimeEventType.reviewSubmitted,
          chatId: chatId,
          senderId: data != null ? _extractInt(data['senderId'] ?? data['sender_id']) : null,
          payload: data));
    }

    void handleReviewIgnored(event) {
      final data = _extractData(event.data);
      final chatId = data != null ? _extractInt(data['chatId'] ?? data['chat_id']) : 0;
      _eventController.add(ChatRealtimeEvent(
          type: ChatRealtimeEventType.reviewIgnored,
          chatId: chatId,
          senderId: data != null ? _extractInt(data['senderId'] ?? data['sender_id']) : null,
          payload: data));
    }

    subs.add(channel.on(ChatRealtimeConstants.eventMessageSent).listen(handleMessageSent));
    subs.add(channel.on(ChatRealtimeConstants.nsEventMessageSent).listen(handleMessageSent));

    subs.add(channel.on(ChatRealtimeConstants.eventChatDeleted).listen(handleChatDeleted));
    subs.add(channel.on(ChatRealtimeConstants.nsEventChatDeleted).listen(handleChatDeleted));

    subs.add(channel.on(ChatRealtimeConstants.eventReviewRequested).listen(handleReviewRequested));
    subs.add(channel.on(ChatRealtimeConstants.nsEventReviewRequested).listen(handleReviewRequested));

    subs.add(channel.on(ChatRealtimeConstants.eventReviewSubmitted).listen(handleReviewSubmitted));
    subs.add(channel.on(ChatRealtimeConstants.nsEventReviewSubmitted).listen(handleReviewSubmitted));

    subs.add(channel.on(ChatRealtimeConstants.eventReviewIgnored).listen(handleReviewIgnored));
    subs.add(channel.on(ChatRealtimeConstants.nsEventReviewIgnored).listen(handleReviewIgnored));

    _channelEventSubs[channelName] = subs;
  }

  @override
  Future<void> unsubscribeFromMessaging({
    required int userId,
  }) async {
    final client = _client;
    if (client == null) {
      return;
    }

    final channelName = ChatRealtimeConstants.getMessagingChannel(userId);

    // 💡 Check if already subscribed with listeners to avoid clearing them
    // This allows ChatController (global) and ChatDetailsController (local) to share
    if (_channelEventSubs.containsKey(channelName) && _channelEventSubs[channelName]!.isNotEmpty) {
      debugPrint('ℹ️ Reverb: Already subscribed to messaging channel $channelName, skipping listener re-attach');
      return;
    }

    await _cancelChannelListeners(
      channelName: channelName,
    );

    client.unsubscribeFromChannel(
      channelName,
    );
  }

  @override
  Future<void> sendTypingIndicator({
    required int chatId,
    required int senderId,
  }) async {
    // 💡 Priority is Whisper for speed and avoiding API overhead
    await whisper(
      channelName: ChatRealtimeConstants.getChatChannel(chatId),
      eventName: ChatRealtimeConstants.whisperTyping,
      data: {
        'chatId': chatId,
        'senderId': senderId,
      },
    );

    // ⛔ Removed redundant GraphQL call to avoid JSON parsing errors and reduce server load
    /*
    try {
      await graphQLService.mutation(
        document: GraphQLChatMutations.sendTypingIndicator,
        variables: {
          'chatId': chatId,
        },
        onSuccess: (_) async {},
        onFailure: (_) async {},
      );
    } catch (e) {
      debugPrint('Error sending typing indicator API: $e');
    }
    */
  }

  @override
  Future<void> sendReadReceipt({
    required int chatId,
    required int receiverId,
  }) async {
    try {
      await graphQLService.mutation(
        document: GraphQLChatMutations.markChatAsRead,
        variables: {
          'id': chatId,
          'receiverId': receiverId,
        },
        onSuccess: (_) async {},
        onFailure: (_) async {},
      );
    } catch (e) {
      debugPrint(
        'Error sending read receipt API: $e',
      );
    }

    await whisper(
      channelName: ChatRealtimeConstants.getChatChannel(chatId),
      eventName: ChatRealtimeConstants.whisperChatRead,
      data: {
        'chatId': chatId,
        'receiverId': receiverId,
      },
    );
  }

  @override
  Future<void> whisper({
    required String channelName,
    required String eventName,
    required Map<String, dynamic> data,
  }) async {
    final client = _client;
    if (client == null || client.connectionState != ConnectionState.connected) {
      return;
    }

    try {
      final fullEventName = eventName.startsWith('client-') ? eventName : 'client-$eventName';

      // 🚨 MANUALLY FORMAT WHISPER
      // ReverbClient lacks a .trigger() method. Whispers are sent as raw JSON
      // through the socket with a specific format.
      final whisperMessage = jsonEncode({
        'event': fullEventName,
        'data': data,
        'channel': channelName,
      });

      // Get the channel to send the message through
      final channel = client.getChannel(channelName) ?? client.subscribeToPrivateChannel(channelName);

      // ignore: avoid_dynamic_calls
      (channel as dynamic).sendMessage(whisperMessage);

      debugPrint(
        '📤 Whisper Sent: $fullEventName on $channelName: $data',
      );
    } catch (e) {
      debugPrint(
        '❌ Error sending whisper: $e',
      );
    }
  }

  void _attachRawLogger({
    required String channelName,
    required dynamic channel,
  }) {
    _channelAllEventSubs[channelName] = channel.stream.listen(
      (event) {
        debugPrint(
          '🧾 Reverb RAW [$channelName] event=${event.eventName} data=${event.data}',
        );
      },
      onError: (e, st) {
        debugPrint(
          '❌ Reverb RAW [$channelName] stream error: $e',
        );
      },
    );
  }

  Future<void> _cancelChannelListeners({
    required String channelName,
  }) async {
    final allSub = _channelAllEventSubs.remove(
      channelName,
    );
    await allSub?.cancel();

    final subs = _channelEventSubs.remove(
      channelName,
    );
    if (subs != null) {
      for (final s in subs) {
        await s.cancel();
      }
    }
  }

  Future<void> _cancelAllChannelListeners() async {
    for (final entry in _channelAllEventSubs.entries) {
      await entry.value.cancel();
    }
    _channelAllEventSubs.clear();

    for (final entry in _channelEventSubs.entries) {
      for (final sub in entry.value) {
        await sub.cancel();
      }
    }
    _channelEventSubs.clear();
  }

  Map<String, dynamic>? _extractData(
    Object? data,
  ) {
    if (data == null) {
      return null;
    }
    if (data is Map) {
      return Map<String, dynamic>.from(
        data,
      );
    }
    if (data is String) {
      try {
        final decoded = jsonDecode(
          data,
        );
        if (decoded is Map) {
          return Map<String, dynamic>.from(
            decoded,
          );
        }
      } catch (e) {
        debugPrint(
          '❌ Error decoding Reverb event data: $e',
        );
      }
    }
    return null;
  }

  int _extractInt(
    dynamic value,
  ) {
    if (value == null) {
      return 0;
    }
    if (value is num) {
      return value.toInt();
    }
    if (value is String) {
      return int.tryParse(
            value,
          ) ??
          0;
    }
    return 0;
  }

  void _handleTyping(
    Map<String, dynamic>? data,
    int chatId,
  ) {
    _eventController.add(
      ChatRealtimeEvent(
        type: ChatRealtimeEventType.typing,
        chatId: chatId,
        senderId: data != null
            ? _extractInt(
                data['senderId'] ?? data['sender_id'],
              )
            : null,
        payload: data,
      ),
    );
  }

  void _handleRead(
    Map<String, dynamic>? data,
    int chatId,
  ) {
    _eventController.add(
      ChatRealtimeEvent(
        type: ChatRealtimeEventType.messageRead,
        chatId: chatId,
        senderId: data != null
            ? _extractInt(
                data['receiverId'] ?? data['receiver_id'],
              )
            : null,
        payload: data,
      ),
    );
  }

  void dispose() {
    _eventController.close();
    _connectionController.close();

    disconnect();
  }
}
