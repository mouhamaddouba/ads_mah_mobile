import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/routing/ads_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/ad_status_enum.dart';
import '../../domain/entities/ad.dart';
import '../../providers/ads_favorite_changes_tracking_provider.dart';
import '../../providers/ads_service_provider.dart';
import 'ui/ads_ui_state.dart';
import 'view_models/ad_view_model.dart';

class AdsController extends AutoDisposeNotifier<AdsUiState> {
  @override
  AdsUiState build() {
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

  AdsUiState _onInit() => AdsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required String title,
    required bool isWithGoToSearch,
    required int? categoryId,
    required AdStatusEnum? status,
    required List<Ad>? ads,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    if (ads != null) {
      state = state.copyWith(
        isLoadingAdViewModels: false,
        title: title,
        isWithGoToSearch: isWithGoToSearch,
        viewModels: ads.map(
          (
            Ad ad,
          ) {
            return AdViewModel(
              data: ad,
            );
          },
        ).toList(),
      );

      await onSuccess(
        '',
      );
      return;
    }

    await _getAllAds(
      categoryId: categoryId!,
      status: status!,
      title: title,
      isWithGoToSearch: isWithGoToSearch,
      onSuccess: onSuccess,
      onFailure: onFailure,
    );
  }

  void homeOrAdDetailsToAdDetails({
    required int adId,
  }) async {
    final result = await ref.homeOrAdDetailsToAdDetails(
      adId: adId,
    );

    final adsFavoriteChangesTrackingNotifier = ref.read(
      adsFavoriteChangesTrackingProvider.notifier,
    );

    if (result != null) {
      adsFavoriteChangesTrackingNotifier.state = {
        ...result,
      };
    }
  }

  Future<void> _getAllAds({
    required int categoryId,
    required AdStatusEnum status,
    required String title,
    required bool isWithGoToSearch,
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
    final result = await adsService.getAll(
      categoryIdParameter: categoryId,
      statusParameter: status,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingAdViewModels: false,
          title: title,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        List<Ad> ads,
      ) async {
        state = state.copyWith(
          isLoadingAdViewModels: false,
          title: title,
          isWithGoToSearch: isWithGoToSearch,
          viewModels: ads.map(
            (
              Ad ad,
            ) {
              return AdViewModel(
                data: ad,
              );
            },
          ).toList(),
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  Future<void> toggleFavorite({
    required int adId,
    required bool currentIsFavorited,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.currentAdIdsBeingFavoriteToggled.contains(
      adId,
    )) {
      return;
    }

    state = state.copyWith(
      currentAdIdsBeingFavoriteToggled: state.currentAdIdsBeingFavoriteToggled
        ..add(
          adId,
        ),
    );

    final authService = ref.read(
      authServiceProvider,
    );
    final authUser = await authService.user;
    final userId = authUser?.id ?? -1;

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
          currentAdIdsBeingFavoriteToggled: state.currentAdIdsBeingFavoriteToggled
            ..remove(
              adId,
            ),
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
            adId: !currentIsFavorited,
          };

          state = state.copyWith(
            currentAdIdsBeingFavoriteToggled: state.currentAdIdsBeingFavoriteToggled
              ..remove(
                adId,
              ),
          );

          await onSuccess(
            '',
          );
        }
        if (!isSuccess) {
          state = state.copyWith(
            currentAdIdsBeingFavoriteToggled: state.currentAdIdsBeingFavoriteToggled
              ..remove(
                adId,
              ),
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