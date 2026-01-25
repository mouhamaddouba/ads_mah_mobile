import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/chat_service_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/chat_repository_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/ad.dart';
import 'ui/ad_contact_ui_state.dart';

class AdContactController extends AutoDisposeFamilyNotifier<AdContactUiState, Ad> {
  @override
  AdContactUiState build(
    Ad ad,
  ) {
    _onInit();

    final defaultMessage = '${ref.localizations.howAreYou(ad.user?.username ?? '')} '
        '${ref.localizations.iFoundYourAdInteresting}';

    return AdContactUiState.defaultObj(
      ad: ad,
    ).copyWith(
      message: defaultMessage,
    );
  }

  void _onInit() async {
    final authService = ref.read(
      authServiceProvider,
    );
    final chatRepository = ref.read(
      chatRepositoryProvider,
    );

    final user = await authService.user;

    Chat? existingChat;
    if (user != null) {
      try {
        final chats = await chatRepository.fetchChatsGraphQL(
          currentUserId: user.id,
        );

        for (final chat in chats) {
          if (chat.adId == state.ad.id) {
            existingChat = chat;
            break;
          }
        }
      } catch (e) {
        // Ignore error
      }
    }

    state = state.copyWith(
      currentUser: user,
      existingChat: existingChat,
    );
  }

  void onMessageChanged(
    String value,
  ) {
    state = state.copyWith(
      message: value,
    );
  }

  Future<void> onSendPressed({
    required void Function(
      Chat chat,
    ) onSuccess,
    required void Function(
      String message,
    ) onFailure,
  }) async {
    if (state.message.trim().isEmpty) {
      return;
    }

    var currentUser = state.currentUser;

    if (currentUser?.id == null) {
      final authService = ref.read(
        authServiceProvider,
      );

      if (authService.isGuest) {
        onFailure(
          ref.localizations.pleaseLoginFirst,
        );
        return;
      }

      // Not guest, try to fetch user
      currentUser = await authService.user;
      if (currentUser == null) {
        onFailure(
          'Something went wrong',
        );
        return;
      }

      state = state.copyWith(
        currentUser: currentUser,
      );
    }

    state = state.copyWith(
      isSending: true,
    );

    try {
      final chatService = ref.read(
        chatServiceProvider,
      );

      await chatService.startChat(
        adId: state.ad.id!,
        senderId: currentUser!.id,
        content: state.message,
      );

      // Fetch the newly created chat (or existing one)
      final chatRepository = ref.read(
        chatRepositoryProvider,
      );
      final chats = await chatRepository.fetchChatsGraphQL(
        currentUserId: currentUser.id,
      );

      final chat = chats.firstWhere(
        (c) => c.adId == state.ad.id,
      );

      onSuccess(chat);
    } catch (e) {
      onFailure(
        e.toString(),
      );
    } finally {
      state = state.copyWith(
        isSending: false,
      );
    }
  }
}
