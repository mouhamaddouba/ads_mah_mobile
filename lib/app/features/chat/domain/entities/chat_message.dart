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
  ) =>
      ChatMessage(
        id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
        chatId: int.tryParse(json['chat_id']?.toString() ?? '0') ?? 0,
        senderId: int.tryParse(json['sender_id']?.toString() ?? '0') ?? 0,
        content: json['content']?.toString() ?? '',
        type: ChatMessageType.fromString(
          json['type']?.toString(),
        ),
        imageUrl: json['image_url']?.toString(),
        createdAt: DateTime.tryParse(
              json['created_at']?.toString() ?? '',
            ) ??
            DateTime.now(),
        readAt: json['read_at'] != null ? DateTime.tryParse(json['read_at'].toString()) : null,
      );

  factory ChatMessage.fromGraphQL(
    Map<String, dynamic> json,
    int chatId,
  ) {
    try {
      final id = int.tryParse(json['id']?.toString() ?? '0') ?? 0;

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

      return ChatMessage(
        id: id,
        chatId: chatId,
        senderId: int.tryParse(
              senderMap?['id']?.toString() ?? '0',
            ) ??
            0,
        content: json['content']?.toString() ?? '',
        type: ChatMessageType.fromString(
          json['type']?.toString(),
        ),
        imageUrl: null,
        createdAt: DateTime.tryParse(
              json['createdAt']?.toString() ?? '',
            ) ??
            DateTime.now(),
        readAt: json['readAt'] != null
            ? DateTime.tryParse(
                json['readAt'].toString(),
              )
            : null,
      );
    } catch (e) {
      return ChatMessage.defaultObj().copyWith(
        chatId: chatId,
      );
    }
  }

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
  }) =>
      ChatMessage(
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
