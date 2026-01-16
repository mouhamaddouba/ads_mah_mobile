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
}
