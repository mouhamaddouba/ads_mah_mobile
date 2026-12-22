import 'dart:async';

import 'package:ads_mah_mobile/app/core/network/mock/mock_database.dart';
import 'package:ads_mah_mobile/app/core/network/mock/mock_realtime_bus.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/services/i_realtime_service.dart';

/// Realtime service used with the mock backend.
///
/// The other party "reads" your message, types for a moment and answers,
/// so the chat screens (typing dots, ticks, incoming bubbles) can be seen working offline.
class MockRealtimeService implements IRealtimeService {
  final _events = StreamController<ChatRealtimeEvent>.broadcast();
  final _connection = StreamController<bool>.broadcast();
  StreamSubscription<Map<String, dynamic>>? _busSubscription;
  final _timers = <Timer>[];
  bool _connected = false;

  MockDatabase get _db => MockDatabase.instance;

  @override
  Future<void> connect({
    required String authToken,
  }) async {
    if (_connected) return;
    _connected = true;
    _connection.add(true);
    _busSubscription = MockRealtimeBus.stream.listen(_onBusEvent);
  }

  @override
  Future<void> disconnect() async {
    _connected = false;
    await _busSubscription?.cancel();
    _busSubscription = null;
    for (final t in _timers) {
      t.cancel();
    }
    _timers.clear();
    _connection.add(false);
  }

  @override
  bool get isConnected => _connected;

  @override
  Stream<bool> get connectionStatusStream => _connection.stream;

  @override
  Stream<ChatRealtimeEvent> get eventStream => _events.stream;

  @override
  Future<void> subscribeToChat({required int chatId}) async {}

  @override
  Future<void> unsubscribeFromChat({required int chatId}) async {}

  @override
  Future<void> subscribeToMessaging({required int userId}) async {}

  @override
  Future<void> unsubscribeFromMessaging({required int userId}) async {}

  @override
  Future<void> sendTypingIndicator({required int chatId, required int senderId}) async {}

  @override
  Future<void> sendReadReceipt({required int chatId, required int receiverId}) async {}

  @override
  Future<void> whisper({
    required String channelName,
    required String eventName,
    required Map<String, dynamic> data,
  }) async {}

  void _later(Duration delay, void Function() action) {
    late Timer timer;
    timer = Timer(delay, () {
      _timers.remove(timer);
      if (_connected) action();
    });
    _timers.add(timer);
  }

  void _onBusEvent(Map<String, dynamic> event) {
    if (event['event'] != 'messageSent') return;
    final chatId = event['chatId'] as int?;
    final senderId = event['senderId'] as int?;
    if (chatId == null) return;
    final chat = _db.chats[chatId];
    if (chat == null) return;
    final ad = _db.ads[chat['adId']];
    if (ad == null) return;
    final otherId = chat['initiatorId'] == senderId ? ad['userId'] as int : chat['initiatorId'] as int;
    if (otherId == senderId) return;

    // 1. Read receipt
    _later(const Duration(milliseconds: 900), () {
      for (final m in (chat['messages'] as List).cast<Map<String, dynamic>>()) {
        if (m['senderId'] == senderId) m['readAt'] ??= MockDatabase.formatDate(DateTime.now());
      }
      _events.add(ChatRealtimeEvent(type: ChatRealtimeEventType.messageRead, chatId: chatId, senderId: otherId, payload: {'chatId': chatId}));
    });

    // 2. Typing
    _later(const Duration(milliseconds: 1600), () {
      _events.add(ChatRealtimeEvent(type: ChatRealtimeEventType.typing, chatId: chatId, senderId: otherId, payload: {'chatId': chatId}));
    });

    // 3. Reply
    _later(const Duration(milliseconds: 3800), () {
      final reply = _replyFor(event['content']?.toString() ?? '');
      final sent = _db.addMessage(chatId: chatId, senderId: otherId, content: reply);
      final message = sent['message'] as Map<String, dynamic>;
      _events.add(
        ChatRealtimeEvent(
          type: ChatRealtimeEventType.messageSent,
          chatId: chatId,
          senderId: otherId,
          payload: {
            'chatId': chatId,
            'message': {
              'id': message['id'],
              'chat_id': chatId,
              'sender_id': otherId,
              'type': 'text',
              'content': reply,
              'read_at': null,
              'created_at': DateTime.now().toUtc().toIso8601String(),
            },
          },
        ),
      );
    });
  }

  String _replyFor(String text) {
    bool has(List<String> words) => words.any(text.contains);
    if (has(['متوفر', 'موجود', 'لسا'])) return 'إيه لسا متوفر، أهلين فيك 🌿';
    if (has(['سعر', 'تفاوض', 'آخر', 'كم'])) return 'السعر قابل للنقاش البسيط وقت المعاينة';
    if (has(['وين', 'موقع', 'عنوان', 'مكان'])) return 'المعاينة بالمكان المذكور بالإعلان، بنتفق عالوقت';
    if (has(['صور', 'صورة'])) return 'أكيد، هلأ ببعتلك صور إضافية';
    if (has(['شكرا', 'شكراً', 'تسلم'])) return 'العفو، بالخدمة دائماً';
    return 'تمام، وصلت رسالتك وبرد عليك بالتفاصيل 👍';
  }
}
