class GraphQLChatMutations {
  static const String sendMessage = r'''
    mutation sendMessage($adId: Int!, $senderId: Int!, $content: String!) {
        createChat(
            adId: $adId,
            senderId: $senderId,
            content: $content,
        ) {
            id
            sender {
              id
              username
            }
            ad {
              id
              title
            }
            chatMessages {
              id
              sender {
                id
                username
              }
              type
              content
              readAt
              createdAt
            }
        }
    }
  ''';

  static const String createChatMessage = r'''
    mutation createChatMessage($chatId: Int!, $senderId: Int!, $type: String!, $content: String!) {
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
    mutation requestUserReview($userId: Int!, $targetId: Int!) {
        reviewRequest(userId: $userId, targetId: $targetId) {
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
    mutation submitUserReview($userId: Int!, $targetId: Int!, $rating: Int!, $text: String!) {
        review(userId: $userId, targetId: $targetId, rating: $rating, text: $text) {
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
