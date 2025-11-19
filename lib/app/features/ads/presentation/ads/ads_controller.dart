import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/routing/ads_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/ad_status_enum.dart';
import '../../domain/entities/ad.dart';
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
      onSuccess: onSuccess,
      onFailure: onFailure,
    );
  }

  void goToAdDetails({
    required int adId,
  }) {
    ref.adsToAdDetails(
      adId: adId,
    );
  }

  Future<void> _getAllAds({
    required int categoryId,
    required AdStatusEnum status,
    String? title,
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

  Future<void> toggleAdFavorite({
    required int userId,
    required int adId,
    required int viewModelIndex,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      isTogglingFavorite: true,
      viewModelIndexBeingFavoriteToggled: viewModelIndex,
    );

    final adsService = ref.read(
      adsServiceProvider,
    );
    final result = await adsService.toggleAdAsFavorite(
      userId: userId,
      adId: adId,
    );
    result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isTogglingFavorite: false,
          viewModelIndexBeingFavoriteToggled: null,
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
          final viewModel = state.viewModels[viewModelIndex];

          state = state.copyWith(
            isTogglingFavorite: false,
            viewModelIndexBeingFavoriteToggled: null,
            viewModels: state.viewModels
              ..[viewModelIndex] = AdViewModel(
                data: viewModel.data.copyWith(
                  isFavorited: !viewModel.data.isFavorited!,
                ),
              ),
          );

          await onSuccess(
            '',
          );
        }
        if (!isSuccess) {
          state = state.copyWith(
            isTogglingFavorite: false,
            viewModelIndexBeingFavoriteToggled: null,
          );

          await onFailure(
            'Error toggling favorite',
            DialogTypeEnum.error,
          );
        }
      },
    );
  }

  ///endregion Events
}