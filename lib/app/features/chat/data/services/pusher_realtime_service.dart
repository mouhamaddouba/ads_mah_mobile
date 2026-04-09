import 'dart:async';
import 'dart:convert';

import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/chat/constants/chat_realtime_constants.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/services/i_realtime_service.dart';
import 'package:ads_mah_mobile/app/graph_ql/chat/graph_ql_chat_mutations.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service.dart';
import 'package:flutter/material.dart' hide ConnectionState;
import 'package:pusher_reverb_flutter/pusher_reverb_flutter.dart';
import '../../constants/chat_constants.dart';

class PusherRealtimeService with WidgetsBindingObserver implements IRealtimeService {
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

  /// ChannelName -> Reference count for listeners
  final Map<String, int> _channelRefCounts = {};

  bool _isReconnecting = false;
  Timer? _reconnectTimer;

  PusherRealtimeService({
    required this.graphQLService,
  }) {
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      debugPrint('🔄 App Resumed: Checking Reverb connection...');
      recoverConnectionIfNeeded();
    }
  }

  Future<void> recoverConnectionIfNeeded() async {
    if (_latestAuthToken == null || _isReconnecting) return;

    if (!isConnected) {
      debugPrint('⚠️ Reverb is disconnected. Attempting silent recovery...');
      _scheduleSilentReconnect(delay: Duration.zero);
    }
  }

  void _scheduleSilentReconnect({Duration delay = const Duration(seconds: 2)}) {
    if (_isReconnecting) return;
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(delay, () async {
      if (_latestAuthToken == null || isConnected) return;

      _isReconnecting = true;
      try {
        debugPrint('🔄 Reconnecting Reverb silently...');
        // Disconnect but don't clear the active refs!
        await _temporarilyDisconnect();

        // Re-connect
        await connect(authToken: _latestAuthToken!);

        // Re-bind all active channels
        final activeChannels = _channelRefCounts.keys.toList();
        for (final channelName in activeChannels) {
          final refCount = _channelRefCounts[channelName] ?? 0;
          if (refCount > 0) {
            if (channelName.startsWith(ChatRealtimeConstants.chatChannelPrefix)) {
              final chatIdStr = channelName.replaceFirst(ChatRealtimeConstants.chatChannelPrefix, '');
              final chatId = int.tryParse(chatIdStr);
              if (chatId != null) {
                await _bindChat(chatId: chatId, channelName: channelName);
              }
            } else if (channelName.startsWith(ChatRealtimeConstants.messagingChannelPrefix)) {
              final userIdStr = channelName.replaceFirst(ChatRealtimeConstants.messagingChannelPrefix, '');
              final userId = int.tryParse(userIdStr);
              if (userId != null) {
                await _bindMessaging(userId: userId, channelName: channelName);
              }
            }
          }
        }
        debugPrint('✅ Slient reconnect and channel re-bind complete.');
      } catch (e) {
        debugPrint('❌ Silent reconnect failed: $e');
        _isReconnecting = false;
        _scheduleSilentReconnect(delay: const Duration(seconds: 5)); // Retry with backoff
      } finally {
        _isReconnecting = false;
      }
    });
  }

  Future<void> _temporarilyDisconnect() async {
    await _connectionSub?.cancel();
    _connectionSub = null;
    await _cancelAllChannelListeners();
    try {
      _client?.disconnect();
    } catch (_) {}
    _client = null;
    if (!_connectionController.isClosed) {
      _connectionController.add(false);
    }
  }

  @override
  bool get isConnected => (_client?.connectionState ?? ConnectionState.disconnected) == ConnectionState.connected;

  @override
  Stream<bool> get connectionStatusStream => _connectionController.stream;

  @override
  Stream<ChatRealtimeEvent> get eventStream => _eventController.stream;

  Future<void>? _connectionPromise;

  @override
  Future<void> connect({
    required String authToken,
  }) async {
    if (_connectionPromise != null) {
      return _connectionPromise;
    }

    _connectionPromise = _doConnect(authToken: authToken);
    try {
      await _connectionPromise;
    } finally {
      _connectionPromise = null;
    }
  }

  Future<void> _doConnect({
    required String authToken,
  }) async {
    _latestAuthToken = authToken;

    // Standard disconnect clears refs. If called manually, it resets state.
    // If called via _reconnectSilently, it bypasses this and uses _temporarilyDisconnect
    if (!_isReconnecting) {
      await disconnect();
    }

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
        return {
          'Authorization': 'Bearer ${_latestAuthToken ?? authToken}',
        };
      },
    );

    _client = client;

    _connectionSub = client.onConnectionStateChange.listen(
      (state) {
        if (!_connectionController.isClosed) {
          _connectionController.add(
            state == ConnectionState.connected,
          );
        }

        if (state == ConnectionState.disconnected) {
          _scheduleSilentReconnect();
        }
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

    _channelRefCounts.clear();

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

    // 💡 Increment reference count
    _channelRefCounts[channelName] = (_channelRefCounts[channelName] ?? 0) + 1;
    debugPrint('🔔 Reverb: Subscribing to chat channel $channelName (Refs: ${_channelRefCounts[channelName]})');

    // 💡 Avoid double-attaching listeners if already listening
    if (_channelEventSubs.containsKey(channelName) && _channelEventSubs[channelName]!.isNotEmpty) {
      return;
    }

    await _bindChat(chatId: chatId, channelName: channelName);
  }

  Future<void> _bindChat({
    required int chatId,
    required String channelName,
  }) async {
    final client = _client;
    if (client == null) return;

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

    // 💡 Decrement reference count
    final count = (_channelRefCounts[channelName] ?? 0) - 1;
    _channelRefCounts[channelName] = count > 0 ? count : 0;
    debugPrint('🔕 Reverb: Unsubscribing from chat channel $channelName (Refs Remaining: ${_channelRefCounts[channelName]})');

    // 💡 Only truly unsubscribe if no more references
    if (_channelRefCounts[channelName]! > 0) {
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

    // 💡 Increment reference count
    _channelRefCounts[channelName] = (_channelRefCounts[channelName] ?? 0) + 1;
    debugPrint('🔔 Reverb: Subscribing to messaging channel $channelName (Refs: ${_channelRefCounts[channelName]})');

    // 💡 Check if already subscribed with listeners to avoid clearing them
    if (_channelEventSubs.containsKey(channelName) && _channelEventSubs[channelName]!.isNotEmpty) {
      return;
    }

    await _bindMessaging(userId: userId, channelName: channelName);
  }

  Future<void> _bindMessaging({
    required int userId,
    required String channelName,
  }) async {
    final client = _client;
    if (client == null) return;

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

    // 💡 Decrement reference count
    final count = (_channelRefCounts[channelName] ?? 0) - 1;
    _channelRefCounts[channelName] = count > 0 ? count : 0;
    debugPrint('🔕 Reverb: Unsubscribing from messaging channel $channelName (Refs Remaining: ${_channelRefCounts[channelName]})');

    // 💡 Only truly unsubscribe if no more references
    if (_channelRefCounts[channelName]! > 0) {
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
      final channel = client.getChannel(
            channelName,
          ) ??
          client.subscribeToPrivateChannel(
            channelName,
          );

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
    WidgetsBinding.instance.removeObserver(this);
    _eventController.close();
    _connectionController.close();

    disconnect();
  }
}
