import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/ad_spec.dart';
import 'ui/ad_specs_ui_state.dart';
import 'view_models/ad_spec_view_model.dart';

class AdSpecsController extends AutoDisposeNotifier<AdSpecsUiState> {
  @override
  AdSpecsUiState build() {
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

  AdSpecsUiState _onInit() => AdSpecsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required List<AdSpec> specs,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    state = state.copyWith(
      isLoadingAdSpecViewModels: false,
      viewModels: specs.map(
        (
          AdSpec spec,
        ) {
          return AdSpecViewModel(
            data: spec,
          );
        },
      ).toList(),
    );
  }

  ///endregion Events
}