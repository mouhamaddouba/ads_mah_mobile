import 'chat_member.dart';
import 'chat_message.dart';

/// Represents a chat conversation in the chat system.
class Chat {
  final int id;
  final int adId;
  final String adTitle;
  final int adPrice;
  final String? adImageUrl;
  final ChatMember sender;
  final ChatMember adUser;
  final ChatMessage? lastMessage;
  final int unreadCount;
  final bool isOtherPartyTyping;
  final bool chatInitiatorRequestedAReview;
  final bool adPosterRequestedAReview;
  final bool chatInitiatorHasReviewedAlready;
  final bool adPosterHasReviewedAlready;
  final List<ChatMessage> messages;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Chat({
    required this.id,
    required this.adId,
    required this.adTitle,
    required this.adPrice,
    required this.adImageUrl,
    required this.sender,
    required this.adUser,
    required this.lastMessage,
    required this.unreadCount,
    required this.isOtherPartyTyping,
    required this.chatInitiatorRequestedAReview,
    required this.adPosterRequestedAReview,
    required this.chatInitiatorHasReviewedAlready,
    required this.adPosterHasReviewedAlready,
    required this.messages,
    required this.createdAt,
    required this.updatedAt,
  });

  Chat.defaultObj()
      : this(
          id: 0,
          adId: 0,
          adTitle: '',
          adPrice: 0,
          adImageUrl: null,
          sender: ChatMember.defaultObj(),
          adUser: ChatMember.defaultObj(),
          lastMessage: null,
          unreadCount: 0,
          isOtherPartyTyping: false,
          chatInitiatorRequestedAReview: false,
          adPosterRequestedAReview: false,
          chatInitiatorHasReviewedAlready: false,
          adPosterHasReviewedAlready: false,
          messages: const [],
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

  /// Returns the other party in the chat based on current user ID.
  ChatMember getOtherParty(
    int currentUserId,
  ) {
    return sender.id == currentUserId ? adUser : sender;
  }

  factory Chat.fromJson(
    Map<String, dynamic> json,
  ) =>
      Chat(
        id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
        adId: int.tryParse(json['ad_id']?.toString() ?? '0') ?? 0,
        adTitle: json['ad_title']?.toString() ?? '',
        adPrice: int.tryParse(json['ad_price']?.toString() ?? '0') ?? 0,
        adImageUrl: json['ad_image_url']?.toString(),
        sender: ChatMember.fromJson(
          json['sender'] as Map<String, dynamic>,
        ),
        adUser: ChatMember.fromJson(
          json['ad_user'] as Map<String, dynamic>,
        ),
        lastMessage: json['last_message'] != null
            ? ChatMessage.fromJson(
                json['last_message'] as Map<String, dynamic>,
              )
            : null,
        unreadCount: int.tryParse(json['unread_count']?.toString() ?? '0') ?? 0,
        isOtherPartyTyping: json['is_other_party_typing'] == true ||
            json['is_other_party_typing'] == 'true' ||
            json['is_other_party_typing'] == 1 ||
            json['is_other_party_typing'] == '1',
        chatInitiatorRequestedAReview: json['chat_initiator_requested_a_review'] == true || json['chat_initiator_requested_a_review'] == 1,
        adPosterRequestedAReview: json['ad_poster_requested_a_review'] == true || json['ad_poster_requested_a_review'] == 1,
        chatInitiatorHasReviewedAlready: json['chat_initiator_has_reviewed_already'] == true || json['chat_initiator_has_reviewed_already'] == 1,
        adPosterHasReviewedAlready: json['ad_poster_has_reviewed_already'] == true || json['ad_poster_has_reviewed_already'] == 1,
        messages: (json['messages'] as List<dynamic>?)
                ?.map(
                  (m) => ChatMessage.fromJson(m as Map<String, dynamic>),
                )
                .toList() ??
            const [],
        createdAt: DateTime.tryParse(
              json['created_at']?.toString() ?? '',
            )?.toLocal() ??
            DateTime.now(),
        updatedAt: DateTime.tryParse(
              json['updated_at']?.toString() ?? '',
            )?.toLocal() ??
            DateTime.now(),
      );

  /// Calculates the unread count from a list of messages.
  static int calculateUnreadCount({
    required List<dynamic>? messages,
    required int currentUserId,
  }) {
    var count = 0;
    if (messages == null) {
      return 0;
    }
    final myIdStr = currentUserId.toString().trim();

    for (final message in messages) {
      if (message is Map) {
        // 1. Determine Sender ID
        final senderData = message['sender'] ?? message['sender_id'];
        String msgSenderIdStr = '';
        if (senderData is Map) {
          msgSenderIdStr = (senderData['id']?.toString() ?? senderData['ID']?.toString() ?? '').trim();
        } else {
          msgSenderIdStr = (senderData?.toString() ?? '').trim();
        }

        // 2. Determine Read Status
        final readAtValue = message['readAt'] ?? message['read_at'];

        var isUnread = false;
        if (readAtValue == null) {
          isUnread = true;
        } else {
          final readAtStr = readAtValue.toString().trim().toLowerCase();
          if (readAtStr == '' || readAtStr == 'null' || readAtStr == '0' || readAtStr == 'false') {
            isUnread = true;
          }
        }

        // 3. Compare with My ID
        final isFromMe = msgSenderIdStr == myIdStr || msgSenderIdStr == '0' || msgSenderIdStr.isEmpty;

        if (!isFromMe && isUnread) {
          count++;
        }
      } else if (message is ChatMessage) {
        final isFromOthers = message.senderId != 0 && message.senderId.toString().trim() != myIdStr;
        if (isFromOthers && message.readAt == null) {
          count++;
        }
      }
    }
    return count;
  }

  factory Chat.fromGraphQL(
    Map<String, dynamic> json,
    int currentUserId,
  ) {
    try {
      final chatId = int.tryParse(json['id']?.toString() ?? '0') ?? 0;
      final messages = json['chatMessages'] as List<dynamic>?;
      ChatMessage? lastMsg;
      if (messages != null && messages.isNotEmpty) {
        final latest = messages.first;
        if (latest is Map<String, dynamic>) {
          lastMsg = ChatMessage.fromGraphQL(
            latest,
            chatId,
          );
        }
      }

      final ad = json['ad'];
      Map<String, dynamic>? adMap;
      if (ad is Map<String, dynamic>) {
        adMap = ad;
      } else if (ad is List && ad.isNotEmpty) {
        final first = ad.first;
        if (first is Map<String, dynamic>) {
          adMap = first;
        }
      }

      final image = adMap?['image'];
      Map<String, dynamic>? imageMap;
      if (image is Map<String, dynamic>) {
        imageMap = image;
      } else if (image is List && image.isNotEmpty) {
        final first = image.first;
        if (first is Map<String, dynamic>) {
          imageMap = first;
        }
      }

      final sender = json['sender'];
      Map<String, dynamic>? senderMap;
      if (sender is Map<String, dynamic>) {
        senderMap = sender;
      } else if (sender is List && sender.isNotEmpty) {
        final first = sender.first;
        if (first is Map<String, dynamic>) {
          senderMap = first;
        }
      }

      final adUser = adMap?['user'];
      Map<String, dynamic>? adUserMap;
      if (adUser is Map<String, dynamic>) {
        adUserMap = adUser;
      } else if (adUser is List && adUser.isNotEmpty) {
        final first = adUser.first;
        if (first is Map<String, dynamic>) {
          adUserMap = first;
        }
      }

      final calculatedUnreadCount = Chat.calculateUnreadCount(
        messages: messages,
        currentUserId: currentUserId,
      );

      return Chat(
        id: chatId,
        adId: int.tryParse(adMap?['id']?.toString() ?? '0') ?? 0,
        adTitle: adMap?['title']?.toString() ?? '',
        adPrice: int.tryParse(adMap?['price']?.toString() ?? '0') ?? 0,
        adImageUrl: imageMap?['uri']?.toString(),
        sender: ChatMember.fromGraphQL(
          senderMap ?? {},
        ),
        adUser: ChatMember.fromGraphQL(
          adUserMap ?? {},
        ),
        lastMessage: lastMsg,
        unreadCount: calculatedUnreadCount,
        isOtherPartyTyping: false,
        chatInitiatorRequestedAReview: json['chatInitiatorRequestedAReview'] as bool? ?? false,
        adPosterRequestedAReview: json['adPosterRequestedAReview'] as bool? ?? false,
        chatInitiatorHasReviewedAlready: json['chatInitiatorHasReviewedAlready'] as bool? ?? false,
        adPosterHasReviewedAlready: json['adPosterHasReviewedAlready'] as bool? ?? false,
        messages: (json['chatMessages'] as List<dynamic>?)
                ?.map(
                  (m) => ChatMessage.fromGraphQL(m as Map<String, dynamic>, chatId),
                )
                .toList() ??
            const [],
        createdAt: lastMsg?.createdAt ?? DateTime.now(),
        updatedAt: lastMsg?.createdAt ?? DateTime.now(),
      );
    } catch (e) {
      // If we still get a type mismatch, it might be at the field access level
      // Rethrow with more info to help debugging
      throw Exception('Error mapping Chat from GraphQL (ID: ${json['id']}): $e');
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'ad_id': adId,
        'ad_title': adTitle,
        'ad_price': adPrice,
        'ad_image_url': adImageUrl,
        'sender': sender.toJson(),
        'ad_user': adUser.toJson(),
        'last_message': lastMessage?.toJson(),
        'unread_count': unreadCount,
        'is_other_party_typing': isOtherPartyTyping,
        'chat_initiator_requested_a_review': chatInitiatorRequestedAReview,
        'ad_poster_requested_a_review': adPosterRequestedAReview,
        'chat_initiator_has_reviewed_already': chatInitiatorHasReviewedAlready,
        'ad_poster_has_reviewed_already': adPosterHasReviewedAlready,
        'messages': messages.map((m) => m.toJson()).toList(),
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt.toIso8601String(),
      };

  Chat copyWith({
    int? id,
    int? adId,
    String? adTitle,
    int? adPrice,
    String? adImageUrl,
    ChatMember? sender,
    ChatMember? adUser,
    ChatMessage? lastMessage,
    int? unreadCount,
    bool? isOtherPartyTyping,
    bool? chatInitiatorRequestedAReview,
    bool? adPosterRequestedAReview,
    bool? chatInitiatorHasReviewedAlready,
    bool? adPosterHasReviewedAlready,
    List<ChatMessage>? messages,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      Chat(
        id: id ?? this.id,
        adId: adId ?? this.adId,
        adTitle: adTitle ?? this.adTitle,
        adPrice: adPrice ?? this.adPrice,
        adImageUrl: adImageUrl ?? this.adImageUrl,
        sender: sender ?? this.sender,
        adUser: adUser ?? this.adUser,
        lastMessage: lastMessage ?? this.lastMessage,
        unreadCount: unreadCount ?? this.unreadCount,
        isOtherPartyTyping: isOtherPartyTyping ?? this.isOtherPartyTyping,
        chatInitiatorRequestedAReview: chatInitiatorRequestedAReview ?? this.chatInitiatorRequestedAReview,
        adPosterRequestedAReview: adPosterRequestedAReview ?? this.adPosterRequestedAReview,
        chatInitiatorHasReviewedAlready: chatInitiatorHasReviewedAlready ?? this.chatInitiatorHasReviewedAlready,
        adPosterHasReviewedAlready: adPosterHasReviewedAlready ?? this.adPosterHasReviewedAlready,
        messages: messages ?? this.messages,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}
