/// Represents a message type in the chat system.
enum ChatMessageType {
  text,
  image;

  static ChatMessageType fromString(
    String? value,
  ) {
    switch (value?.toLowerCase()) {
      case 'image':
        return ChatMessageType.image;
      case 'text':
      default:
        return ChatMessageType.text;
    }
  }
}

/// Represents a chat message in the chat system.
class ChatMessage {
  final int id;
  final int chatId;
  final int senderId;
  final String content;
  final ChatMessageType type;
  final String? imageUrl;
  final DateTime createdAt;
  final DateTime? readAt;

  const ChatMessage({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.content,
    required this.type,
    required this.imageUrl,
    required this.createdAt,
    required this.readAt,
  });

  ChatMessage.defaultObj()
    : this(
        id: 0,
        chatId: 0,
        senderId: 0,
        content: '',
        type: ChatMessageType.text,
        imageUrl: null,
        createdAt: DateTime.now(),
        readAt: null,
      );

  bool get isRead => readAt != null;

  factory ChatMessage.fromJson(
    Map<String, dynamic> json,
  ) => ChatMessage(
    id: json['id'] as int,
    chatId: json['chat_id'] as int,
    senderId: json['sender_id'] as int,
    content: json['content'] as String? ?? '',
    type: ChatMessageType.fromString(
      json['type'] as String?,
    ),
    imageUrl: json['image_url'] as String?,
    createdAt:
        DateTime.tryParse(
          json['created_at'] as String? ?? '',
        ) ??
        DateTime.now(),
    readAt: json['read_at'] != null
        ? DateTime.tryParse(
            json['read_at'] as String,
          )
        : null,
  );

  factory ChatMessage.fromGraphQL(
    Map<String, dynamic> json,
    int chatId,
  ) => ChatMessage(
    id: int.tryParse(json['id'].toString()) ?? 0,
    chatId: chatId,
    senderId: int.tryParse(json['sender']?['id']?.toString() ?? '0') ?? 0,
    content: json['content'] as String? ?? '',
    type: ChatMessageType.fromString(
      json['type'] as String?,
    ),
    imageUrl: null,
    createdAt:
        DateTime.tryParse(
          json['createdAt'] as String? ?? '',
        ) ??
        DateTime.now(),
    readAt: json['readAt'] != null
        ? DateTime.tryParse(
            json['readAt'] as String,
          )
        : null,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'chat_id': chatId,
    'sender_id': senderId,
    'content': content,
    'type': type.name,
    'image_url': imageUrl,
    'created_at': createdAt.toIso8601String(),
    'read_at': readAt?.toIso8601String(),
  };

  ChatMessage copyWith({
    int? id,
    int? chatId,
    int? senderId,
    String? content,
    ChatMessageType? type,
    String? imageUrl,
    DateTime? createdAt,
    DateTime? readAt,
  }) => ChatMessage(
    id: id ?? this.id,
    chatId: chatId ?? this.chatId,
    senderId: senderId ?? this.senderId,
    content: content ?? this.content,
    type: type ?? this.type,
    imageUrl: imageUrl ?? this.imageUrl,
    createdAt: createdAt ?? this.createdAt,
    readAt: readAt ?? this.readAt,
  );
}
