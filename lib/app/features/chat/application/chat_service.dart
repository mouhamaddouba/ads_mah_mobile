import 'package:ads_mah_mobile/app/features/chat/domain/repositories/i_chat_repository.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat.dart';

class ChatService {
  final IChatRepository _chatRepository;

  const ChatService({
    required IChatRepository chatRepository,
  }) : _chatRepository = chatRepository;

  Future<void> startChat({
    required int adId,
    required int senderId,
    required String content,
  }) async {
    return _chatRepository.startChat(
      adId: adId,
      senderId: senderId,
      content: content,
    );
  }

  Future<List<Chat>> fetchChats() async {
    return _chatRepository.fetchChatsGraphQL();
  }
}
