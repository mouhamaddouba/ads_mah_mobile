import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/ad.dart';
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
    await _getAd(
      id: id,
      onSuccess: onSuccess,
      onFailure: onFailure,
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

  ///endregion Events
}