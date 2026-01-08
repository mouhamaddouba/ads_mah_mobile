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
}
