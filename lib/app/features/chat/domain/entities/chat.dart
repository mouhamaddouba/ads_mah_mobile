import 'chat_member.dart';
import 'chat_message.dart';

/// Represents a chat conversation in the chat system.
class Chat {
  final int id;
  final int adId;
  final String adTitle;
  final String? adImageUrl;
  final ChatMember sender;
  final ChatMember adUser;
  final ChatMessage? lastMessage;
  final int unreadCount;
  final bool isOtherPartyTyping;
  final bool canRequestReview;
  final bool hasReviewPending;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Chat({
    required this.id,
    required this.adId,
    required this.adTitle,
    required this.adImageUrl,
    required this.sender,
    required this.adUser,
    required this.lastMessage,
    required this.unreadCount,
    required this.isOtherPartyTyping,
    required this.canRequestReview,
    required this.hasReviewPending,
    required this.createdAt,
    required this.updatedAt,
  });

  Chat.defaultObj()
    : this(
        id: 0,
        adId: 0,
        adTitle: '',
        adImageUrl: null,
        sender: ChatMember.defaultObj(),
        adUser: ChatMember.defaultObj(),
        lastMessage: null,
        unreadCount: 0,
        isOtherPartyTyping: false,
        canRequestReview: false,
        hasReviewPending: false,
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
  ) => Chat(
    id: json['id'] as int,
    adId: json['ad_id'] as int,
    adTitle: json['ad_title'] as String? ?? '',
    adImageUrl: json['ad_image_url'] as String?,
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
    unreadCount: json['unread_count'] as int? ?? 0,
    isOtherPartyTyping: json['is_other_party_typing'] as bool? ?? false,
    canRequestReview: json['can_request_review'] as bool? ?? false,
    hasReviewPending: json['has_review_pending'] as bool? ?? false,
    createdAt:
        DateTime.tryParse(
          json['created_at'] as String? ?? '',
        ) ??
        DateTime.now(),
    updatedAt:
        DateTime.tryParse(
          json['updated_at'] as String? ?? '',
        ) ??
        DateTime.now(),
  );

  factory Chat.fromGraphQL(
    Map<String, dynamic> json,
  ) {
    final chatId = int.tryParse(json['id'].toString()) ?? 0;
    final messages = json['chatMessages'] as List<dynamic>?;
    ChatMessage? lastMsg;
    if (messages != null && messages.isNotEmpty) {
      lastMsg = ChatMessage.fromGraphQL(
        messages.first as Map<String, dynamic>,
        chatId,
      );
    }

    return Chat(
      id: chatId,
      adId: int.tryParse(json['ad']?['id']?.toString() ?? '0') ?? 0,
      adTitle: json['ad']?['title'] as String? ?? '',
      adImageUrl: json['ad']?['image']?['uri'] as String?,
      sender: ChatMember.fromGraphQL(
        json['sender'] as Map<String, dynamic>,
      ),
      adUser: ChatMember.fromGraphQL(
        json['ad']?['user'] as Map<String, dynamic>,
      ),
      lastMessage: lastMsg,
      unreadCount: 0, // Not provided in spec query
      isOtherPartyTyping: false,
      canRequestReview:
          (json['chatInitiatorRequestedAReview'] as bool? ?? false) ||
          (json['adPosterRequestedAReview'] as bool? ?? false),
      hasReviewPending:
          !(json['chatInitiatorHasReviewedAlready'] as bool? ?? false) &&
          !(json['adPosterHasReviewedAlready'] as bool? ?? false),
      createdAt: lastMsg?.createdAt ?? DateTime.now(),
      updatedAt: lastMsg?.createdAt ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'ad_id': adId,
    'ad_title': adTitle,
    'ad_image_url': adImageUrl,
    'sender': sender.toJson(),
    'ad_user': adUser.toJson(),
    'last_message': lastMessage?.toJson(),
    'unread_count': unreadCount,
    'is_other_party_typing': isOtherPartyTyping,
    'can_request_review': canRequestReview,
    'has_review_pending': hasReviewPending,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };

  Chat copyWith({
    int? id,
    int? adId,
    String? adTitle,
    String? adImageUrl,
    ChatMember? sender,
    ChatMember? adUser,
    ChatMessage? lastMessage,
    int? unreadCount,
    bool? isOtherPartyTyping,
    bool? canRequestReview,
    bool? hasReviewPending,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Chat(
    id: id ?? this.id,
    adId: adId ?? this.adId,
    adTitle: adTitle ?? this.adTitle,
    adImageUrl: adImageUrl ?? this.adImageUrl,
    sender: sender ?? this.sender,
    adUser: adUser ?? this.adUser,
    lastMessage: lastMessage ?? this.lastMessage,
    unreadCount: unreadCount ?? this.unreadCount,
    isOtherPartyTyping: isOtherPartyTyping ?? this.isOtherPartyTyping,
    canRequestReview: canRequestReview ?? this.canRequestReview,
    hasReviewPending: hasReviewPending ?? this.hasReviewPending,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
