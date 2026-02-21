import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/routing/ad_details_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/ad_status_enum.dart';
import '../../core/values/enums/publish_ad/publish_ad_mode_enum.dart';
import '../../domain/entities/ad.dart';
import '../../providers/ads_service_provider.dart';
import '../../../../features/chat/providers/chat_repository_provider.dart';
import '../../../../features/chat/domain/entities/chat.dart';
import 'ui/ad_details_ui_state.dart';
import 'view_models/ad_details_view_model.dart';

class AdDetailsController extends AutoDisposeNotifier<AdDetailsUiState> {
  @override
  AdDetailsUiState build() {
    ///region Lifecycle

    final state = _onInit();

    ref.onResume(
      () {
        _onResume();
      },
    );

    ref.onCancel(
      () {
        _onCancel();
      },
    );

    ref.onDispose(
      () {
        _onDispose();
      },
    );

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle

  AdDetailsUiState _onInit() => AdDetailsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {
    final adId = state.viewModel.data.id;
    if (adId != null) {
      _getAd(
        id: adId,
        onSuccess: (message) async {},
        onFailure: (message, dialogTypeEnum) async {},
      );
    }
  }

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required int id,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    // ref.updateLastSeenStatus();

    await _updateAdViews(
      adId: id,
      onSuccess: onSuccess,
      onFailure: onFailure,
    );

    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    if (!isGuest) {
      state = state.copyWith(
        currentUser: await authService.user,
      );
    }

    await _getAd(
      id: id,
      onSuccess: onSuccess,
      onFailure: onFailure,
    );
  }

  void toMyAds() {
    ref.adDetailsToMyAds();
  }

  Future<void> _updateAdViews({
    required int adId,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final adsService = ref.read(
      adsServiceProvider,
    );
    final result = await adsService.updateAdViews(
      adId: adId,
    );
    await result.fold(
      (
        Failure failure,
      ) async {
        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        bool isSuccess,
      ) async {
        await onSuccess(
          '',
        );
      },
    );
  }

  Future<void> _getAd({
    required int id,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final adsService = ref.read(
      adsServiceProvider,
    );
    final result = await adsService.get(
      idParameter: id,
    );
    await result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingAdDetailsViewModel: false,
          isFailedLoading: true,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        Ad ad,
      ) async {
        state = state.copyWith(
          isLoadingAdDetailsViewModel: false,
          viewModel: AdDetailsViewModel(
            data: ad,
          ),
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  Future<void> showComplaint({
    required Future<void> Function() onStart,
  }) async {
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    if (isGuest) {
      ref.adDetailsToLogin();

      return;
    }

    await onStart();
  }

  Future<void> toggleFavorite({
    required int adId,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    if (isGuest) {
      ref.adDetailsToLogin();

      return;
    }

    if (state.isAdBeingFavoriteToggled) {
      return;
    }

    state = state.copyWith(
      isAdBeingFavoriteToggled: true,
    );

    final userId = state.currentUser?.id ?? -1;

    final adsService = ref.read(
      adsServiceProvider,
    );
    final result = await adsService.toggleFavorite(
      userId: userId,
      adId: adId,
      currentIsFavorited: state.viewModel.data.isFavorited!,
    );
    await result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isAdBeingFavoriteToggled: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        bool isSuccess,
      ) async {
        if (isSuccess) {
          state = state.copyWith(
            isAdBeingFavoriteToggled: false,
            viewModel: AdDetailsViewModel(
              data: state.viewModel.data.copyWith(
                isFavorited: !state.viewModel.data.isFavorited!,
                favoritesCount: state.viewModel.data.favoritesCount! + (state.viewModel.data.isFavorited! ? -1 : 1),
              ),
            ),
          );

          await onSuccess(
            '',
          );
        }
        if (!isSuccess) {
          state = state.copyWith(
            isAdBeingFavoriteToggled: false,
          );

          await onFailure(
            'Error toggling ad favorite',
            DialogTypeEnum.error,
          );
        }
      },
    );
  }

  Future<void> toggleAdStatus({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.isDoingManageAdOperation) {
      return;
    }

    state = state.copyWith(
      isAdBeingStatusToggled: true,
    );

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final adsService = ref.read(
      adsServiceProvider,
    );

    final result = await adsService.toggleAdStatus(
      ad: state.viewModel.data,
    );
    await result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isAdBeingStatusToggled: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        bool isSuccess,
      ) async {
        if (isSuccess) {
          state = state.copyWith(
            isAdBeingStatusToggled: false,
            viewModel: AdDetailsViewModel(
              data: state.viewModel.data.copyWith(
                status: state.viewModel.data.status == AdStatusEnum.published ? AdStatusEnum.paused : AdStatusEnum.published,
              ),
            ),
          );

          await onSuccess(
            localizations.adUpdatedSuccessfully,
          );

          // state.onAdFavoriteToggled?.call(
          //   ad.id!,
          //   !currentIsFavorited,
          // );
        }
        if (!isSuccess) {
          state = state.copyWith(
            isAdBeingStatusToggled: false,
          );

          await onFailure(
            'Error toggling ad status',
            DialogTypeEnum.error,
          );
        }
      },
    );
  }

  Future<void> editAd() async {
    if (state.isDoingManageAdOperation) {
      return;
    }

    ref.adDetailsToPublishAd(
      ad: state.viewModel.data,
      mode: PublishAdModeEnum.edit,
    );
  }

  Future<void> deleteAd({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.isDoingManageAdOperation) {
      return;
    }

    state = state.copyWith(
      isAdBeingDeleted: true,
    );

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final adsService = ref.read(
      adsServiceProvider,
    );

    final result = await adsService.deleteAd(
      ad: state.viewModel.data,
    );
    await result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isAdBeingDeleted: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        bool isSuccess,
      ) async {
        if (isSuccess) {
          state = state.copyWith(
            isAdBeingDeleted: false,
          );

          await onSuccess(
            localizations.adDeletedSuccessfully,
          );

          // state.onAdFavoriteToggled?.call(
          //   ad.id!,
          //   !currentIsFavorited,
          // );
        }
        if (!isSuccess) {
          state = state.copyWith(
            isAdBeingDeleted: false,
          );

          await onFailure(
            'Error deleting ad',
            DialogTypeEnum.error,
          );
        }
      },
    );
  }

  Future<void> onMessagePressed() async {
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    if (isGuest) {
      ref.adDetailsToLogin();

      return;
    }

    final ad = state.viewModel.data;
    final existingChatId = ad.existingChatId;

    if (existingChatId != null && existingChatId > 0) {
      if (state.chat?.id == existingChatId) {
        // Chat already fetched and stored, navigate directly
        ref.adDetailsToChatDetails(
          chat: state.chat!,
        );
        return;
      }

      state = state.copyWith(
        isFetchingChat: true,
      );

      try {
        final chatRepository = ref.read(
          chatRepositoryProvider,
        );
        final chats = await chatRepository.fetchChatsGraphQL(
          currentUserId: state.currentUser?.id ?? 0,
        );
        final chat = chats.firstWhere(
          (c) => c.id == existingChatId,
        );

        state = state.copyWith(
          chat: chat,
        );

        ref.adDetailsToChatDetails(
          chat: chat,
        );
      } catch (e) {
        // Fallback to contact if fetch fails or not found
        ref.adDetailsToAdContact(
          ad: ad,
        );
      } finally {
        state = state.copyWith(
          isFetchingChat: false,
        );
      }
    } else {
      // Logic for when existingChatId is null/0.
      // We attempt to fetch all chats to see if we can find one matching this ad.
      state = state.copyWith(
        isFetchingChat: true,
      );

      try {
        final currentUser = state.currentUser ?? await authService.user;

        if (currentUser == null) {
          ref.adDetailsToAdContact(
            ad: ad,
          );
          return;
        }

        final chatRepository = ref.read(
          chatRepositoryProvider,
        );
        final chats = await chatRepository.fetchChatsGraphQL(
          currentUserId: currentUser.id,
        );

        // Find chat for this ad
        Chat? foundChat;
        try {
          foundChat = chats.firstWhere(
            (c) => c.adId == ad.id,
          );
        } catch (_) {}

        if (foundChat != null) {
          state = state.copyWith(
            chat: foundChat,
          );
          ref.adDetailsToChatDetails(
            chat: foundChat,
          );
        } else {
          // No chat found, go to contact page
          ref.adDetailsToAdContact(
            ad: ad,
          );
        }
      } catch (e) {
        // Fallback on error
        ref.adDetailsToAdContact(
          ad: ad,
        );
      } finally {
        state = state.copyWith(
          isFetchingChat: false,
        );
      }
    }
  }

  ///endregion Events
}
