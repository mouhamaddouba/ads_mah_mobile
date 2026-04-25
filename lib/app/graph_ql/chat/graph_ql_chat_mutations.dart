class GraphQLChatMutations {
  static const String sendMessage = r'''
    mutation sendMessage($adId: Int!, $senderId: Int!, $content: String!) {
        createChat(
            adId: $adId,
            senderId: $senderId,
            content: $content,
        ) {
            status
            message
        }
    }
  ''';

  static const String createChatMessage = r'''
    mutation sendMessage($chatId: Int!, $senderId: Int!, $type: String!, $content: String!) {
        createChatMessage(
            chatId: $chatId,
            senderId: $senderId,
            type: $type,
            content: $content,
        ) {
            status
            message
        }
    }
  ''';

  static const String createChatImageMessage = r'''
    mutation sendMessage($chatId: Int!, $senderId: Int!, $type: String!, $content: String!, $file: Upload) {
        createChatMessage(
            chatId: $chatId,
            senderId: $senderId,
            type: $type,
            content: $content,
            file: $file,
        ) {
            status
            message
        }
    }
  ''';

  static const String markChatAsRead = r'''
    mutation markChatAsRead($id: Int!, $receiverId: Int!) {
        updateChatAsRead(id: $id, receiverId: $receiverId) {
            status
            message
        }
    }
  ''';

  static const String sendTypingIndicator = r'''
    mutation sendTypingIndicator($chatId: Int!) {
        typing(chatId: $chatId) {
            status
            message
        }
    }
  ''';

  static const String requestUserReview = r'''
    mutation requestUserReview($chatId: Int!, $userId: Int!, $targetId: Int!) {
        reviewRequest(chatId: $chatId, userId: $userId, targetId: $targetId) {
            status
            message
        }
    }
  ''';

  static const String deleteReviewRequest = r'''
    mutation deleteReviewRequest($userId: Int!, $targetId: Int!) {
        deleteReviewRequest(userId: $userId, targetId: $targetId) {
            status
            message
        }
    }
  ''';

  static const String deleteChats = r'''
    mutation deleteChats($ids: [Int!]!) {
        deleteChats(ids: $ids) {
            status
            message
        }
    }
  ''';
  static const String submitUserReview = r'''
    mutation submitUserReview($chatId: Int!, $userId: Int!, $targetId: Int!, $rating: Int!, $text: String!) {
        review(chatId: $chatId, userId: $userId, targetId: $targetId, rating: $rating, text: $text) {
            status
            message
        }
    }
  ''';

  static const String createBlocklistEntry = r'''
    mutation createBlocklistEntry($blockingUserId: Int!, $blockedUserId: Int!) {
        blocklistEntry(blockingUserId: $blockingUserId, blockedUserId: $blockedUserId) {
            status
            message
        }
    }
  ''';

  static const String deleteBlocklistEntry = r'''
    mutation deleteBlocklistEntry($blockingUserId: Int!, $blockedUserId: Int!) {
        deleteBlocklistEntry(blockingUserId: $blockingUserId, blockedUserId: $blockedUserId) {
            status
            message
        }
    }
  ''';
}
