class GraphQLChatQueries {
  static const String fetchChats = r'''
    query fetchChats($offset: Int) {
      chats(offset: $offset) {
        id
        sender {
          id
          username
          profilePic
          memberSince
          lastSeenAt
          isOnline
          blockedCurrentUser
        }
        ad {
          id
          user {
            id
            username
            profilePic
            memberSince
            lastSeenAt
            isOnline
            blockedCurrentUser
          }
          title
          description
          price
          specs {
            categorySpec {
              title
              valueType
              measurementUnit
            }
            value
          }
          image {
            uri
          }
          location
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
          formattedCreatedAtTime
          formattedCreatedAtDate
        }
        adPosterHasReviewedAlready
        chatInitiatorRequestedAReview
        adPosterRequestedAReview
        chatInitiatorHasReviewedAlready
      }
    }
  ''';

  static const String fetchMoreMessages = r'''
    query fetchMoreMessages($chatId: Int!, $lastMessageId: Int!) {
      chatMessages(chatId: $chatId, lastMessageId: $lastMessageId) {
        id
        sender {
          id
          username
        }
        type
        content
        readAt
        createdAt
        formattedCreatedAtTime
        formattedCreatedAtDate
      }
    }
  ''';
}
