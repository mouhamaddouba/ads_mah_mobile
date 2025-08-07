import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/generic/choose_color_sheet/providers/colors_provider.dart';
import 'package:ads_mah_mobile/app/features/generic/choose_color_sheet/view_models/color_view_model.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/choose_color_sheet_ui_state.dart';

class ChooseColorSheetController extends AutoDisposeNotifier<ChooseColorSheetUiState> {
  @override
  ChooseColorSheetUiState build() {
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

  ChooseColorSheetUiState _onInit() {
    final viewModels = _prepareViewModels();

    return const ChooseColorSheetUiState.defaultObj().copyWith(
      viewModels: viewModels,
    );
  }

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void updateSelectedValue({
    required String value,
  }) {
    if (value == state.selectedValue.toString()) {
      return;
    }

    state = state.copyWith(
      selectedValue: value.hexToColor,
    );
  }

  ///endregion Events

  ///region Private functions

  List<ColorViewModel> _prepareViewModels() {
    final colors = ref.read(
      colorsProvider,
    );

    final viewModels = colors
        .map<ColorViewModel>(
          (element) => ColorViewModel(
            data: element,
          ),
        )
        .toList();

    return viewModels;
  }

  ///endregion Private functions
}
