import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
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
    final defaultMessage = 'كيفك ${ad.user?.username ?? ''}؟ لقيت إعلانك ملفت؛ لسا موجود؟';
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
    required void Function() onSuccess,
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
        // TODO: Need a specific "Login Required" localization
        'Login Required',
      );
      return;
    }

    state = state.copyWith(
      isSending: true,
    );

    try {
      final chatRepository = ref.read(
        chatRepositoryProvider,
      );
      await chatRepository.startChat(
        adId: state.ad.id!,
        senderId: state.currentUser!.id,
        content: state.message,
      );
      onSuccess();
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
