import '../entities/chat.dart';
import '../entities/chat_message.dart';

/// Abstract interface for chat data operations.
/// This interface defines the contract for fetching, sending, and managing chats.
abstract class IChatRepository {
  /// Fetches all chats for the current user.
  Future<List<Chat>> getChats();

  /// Fetches messages for a specific chat.
  Future<List<ChatMessage>> getChatMessages({
    required int chatId,
    int? beforeMessageId,
    int limit = 20,
  });

  /// Fetches messages for a specific chat using GraphQL for pagination.
  Future<List<ChatMessage>> getChatMessagesGraphQL({
    required int chatId,
    int? lastMessageId,
  });

  /// Sends a text message to a chat.
  Future<ChatMessage> sendTextMessage({
    required int chatId,
    required String content,
  });

  /// Sends an image message to a chat.
  Future<ChatMessage> sendImageMessage({
    required int chatId,
    required String imagePath,
  });

  /// Marks all messages in a chat as read.
  Future<void> markChatAsRead({
    required int chatId,
    required int receiverId,
  });

  /// Deletes a chat (Telegram-style: deleted for both users).
  Future<void> deleteChat({
    required int chatId,
  });

  /// Deletes multiple chats.
  Future<void> deleteChats({
    required List<int> chatIds,
  });

  /// Requests a review from the other party.
  Future<void> requestReview({
    required int chatId,
    required int receiverId,
  });

  /// Ignores a review request from the other party.
  Future<void> ignoreReview({
    required int chatId,
    required int receiverId,
  });

  /// Starts a new chat for an ad with an initial message.
  Future<void> startChat({
    required int adId,
    required int senderId,
    required String content,
  });

  /// Fetches all chats using GraphQL as per the spec.
  Future<List<Chat>> fetchChatsGraphQL({
    required int currentUserId,
    int offset = 0,
  });

  /// Submits a review for the vendor/buyer.
  Future<void> submitReview({
    required int chatId,
    required int receiverId,
    required int rating,
    required String comment,
  });

  /// Blocks a user.
  Future<void> blockUser({
    required int userId,
  });

  /// Unblocks a user.
  Future<void> unblockUser({
    required int userId,
  });
}
