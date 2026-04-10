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

enum MessageStatus {
  loading,
  sent,
  seen,
  error,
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
  final MessageStatus status;

  const ChatMessage({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.content,
    required this.type,
    required this.imageUrl,
    required this.createdAt,
    required this.readAt,
    this.status = MessageStatus.sent,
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
          status: MessageStatus.sent,
        );

  bool get isRead => readAt != null;

  factory ChatMessage.fromJson(
    Map<String, dynamic> json,
  ) {
    final readAtValue = json['read_at'] ?? json['readAt'];
    final readAt = readAtValue != null
        ? DateTime.tryParse(
            readAtValue.toString(),
          )?.toLocal()
        : null;

    final senderId = int.tryParse(json['sender_id']?.toString() ?? '') ??
        int.tryParse(json['senderId']?.toString() ?? '') ??
        int.tryParse(json['user_id']?.toString() ?? '') ??
        int.tryParse(json['userID']?.toString() ?? '') ??
        int.tryParse(json['senderID']?.toString() ?? '') ??
        int.tryParse(json['sender']?['id']?.toString() ?? '') ??
        int.tryParse(json['sender']?['ID']?.toString() ?? '') ??
        0;

    final id = int.tryParse(json['id']?.toString() ?? '0') ?? 0;
    final chatId = int.tryParse(json['chat_id']?.toString() ?? '') ??
        int.tryParse(json['chatId']?.toString() ?? '') ??
        int.tryParse(json['chatID']?.toString() ?? '') ??
        0;
    final content = json['content']?.toString() ?? '';
    final type = ChatMessageType.fromString(
      json['type']?.toString(),
    );
    var imageUrl = json['image_url']?.toString() ?? json['imageUrl']?.toString();
    if (type == ChatMessageType.image && (imageUrl == null || imageUrl.isEmpty)) {
      imageUrl = content;
      // if (imageUrl.isNotEmpty && !imageUrl.startsWith('http') && !imageUrl.startsWith('assets')) {
      //   imageUrl = imageUrl.toResourcesUploadsUrl;
      // }
    }

    final createdAtValue = json['created_at'] ?? json['createdAt'] ?? '';
    final createdAt = (DateTime.tryParse(createdAtValue.toString()))?.toLocal() ?? DateTime.now();

    return ChatMessage(
      id: id,
      chatId: chatId,
      senderId: senderId,
      content: content,
      type: type,
      imageUrl: imageUrl,
      createdAt: createdAt,
      readAt: readAt,
      status: statusFromReadAt(
        readAt,
      ),
    );
  }

  static MessageStatus statusFromReadAt(
    DateTime? readAt,
  ) {
    return readAt != null ? MessageStatus.seen : MessageStatus.sent;
  }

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

      final readAt = json['readAt'] != null
          ? DateTime.tryParse(
              json['readAt'].toString(),
            )?.toLocal()
          : null;

      final content = json['content']?.toString() ?? '';
      final type = ChatMessageType.fromString(
        json['type']?.toString(),
      );

      // Use content as imageUrl if type is image and no specific imageUrl is provided
      // (GraphQL usually returns it in content for this schema)
      var imageUrl = type == ChatMessageType.image ? content : null;
      // if (imageUrl != null && imageUrl.isNotEmpty && !imageUrl.startsWith('http') && !imageUrl.startsWith('assets')) {
      //   imageUrl = imageUrl.toResourcesUploadsUrl;
      // }

      return ChatMessage(
        id: id,
        chatId: chatId,
        senderId: int.tryParse(
              senderMap?['id']?.toString() ?? '0',
            ) ??
            0,
        content: content,
        type: type,
        imageUrl: imageUrl,
        createdAt: DateTime.tryParse(
              json['createdAt']?.toString() ?? '',
            )?.toLocal() ??
            DateTime.now(),
        readAt: readAt,
        status: statusFromReadAt(readAt),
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
    MessageStatus? status,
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
        status: status ?? this.status,
      );
}
