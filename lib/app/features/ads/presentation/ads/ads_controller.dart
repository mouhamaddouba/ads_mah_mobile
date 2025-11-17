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
    required int categoryId,
    required AdStatusEnum status,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    await _getAllAds(
      categoryId: categoryId,
      status: status,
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
    final allCategories = await adsService.getAll(
      categoryIdParameter: categoryId,
      statusParameter: status,
    );
    allCategories.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingAdViewModels: false,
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

  ///endregion Events
}