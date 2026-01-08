class GraphQLChatQueries {
  static const String fetchChats = r'''
    query fetchChats {
      chats {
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
        chatInitiatorRequestedAReview
        chatInitiatorHasReviewedAlready
        adPosterRequestedAReview
        adPosterHasReviewedAlready
      }
    }
  ''';
}
