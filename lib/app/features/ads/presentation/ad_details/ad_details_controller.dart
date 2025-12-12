import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/routing/ad_details_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/ad.dart';
import '../../providers/ads_favorite_changes_tracking_provider.dart';
import '../../providers/ads_service_provider.dart';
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

  void _onResume() {}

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
    ref.updateLastSeenStatus();

    _updateAdViews(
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
    result.fold(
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
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingAdDetailsViewModel: false,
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
    );
    result.fold(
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
          final adsFavoriteChangesTrackingNotifier = ref.read(
            adsFavoriteChangesTrackingProvider.notifier,
          );
          adsFavoriteChangesTrackingNotifier.state = {
            ...adsFavoriteChangesTrackingNotifier.state,
            adId: !state.viewModel.data.isFavorited!,
          };

          state = state.copyWith(
            isAdBeingFavoriteToggled: false,
            viewModel: AdDetailsViewModel(
              data: state.viewModel.data.copyWith(
                isFavorited: !state.viewModel.data.isFavorited!,
                favoritesCount:
                    state.viewModel.data.favoritesCount! + (state.viewModel.data.isFavorited! ? -1 : 1),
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

  ///endregion Events
}