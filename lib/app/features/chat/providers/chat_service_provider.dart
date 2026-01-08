import 'package:ads_mah_mobile/app/features/chat/application/chat_service.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/chat_repository_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final chatServiceProvider = Provider<ChatService>(
  (ref) {
    final chatRepository = ref.watch(
      chatRepositoryProvider,
    );
    return ChatService(
      chatRepository: chatRepository,
    );
  },
);
