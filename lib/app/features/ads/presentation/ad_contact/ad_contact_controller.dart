import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/chat_service_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/ad.dart';
import 'ui/ad_contact_ui_state.dart';

class AdContactController extends AutoDisposeFamilyNotifier<AdContactUiState, Ad> {
  @override
  AdContactUiState build(
    Ad ad,
  ) {
    _onInit();

    final defaultMessage =
        '${ref.localizations.howAreYou(ad.user?.username ?? '')} '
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

    final user = await authService.user;

    state = state.copyWith(
      currentUser: user,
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
    required void Function({
      int? chatId,
    })
    onSuccess,
    required void Function(
      String message,
    )
    onFailure,
  }) async {
    if (state.message.trim().isEmpty) {
      return;
    }

    if (state.currentUser?.id == null) {
      onFailure(
        ref.localizations.pleaseLoginFirst,
      );
      return;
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
        senderId: state.currentUser!.id,
        content: state.message,
      );

      // await chatService.fetchChats();

      onSuccess(
        chatId: (state.ad.existingChatId != null && state.ad.existingChatId! > 0)
            ? state.ad.existingChatId
            : null,
      );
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
