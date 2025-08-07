import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../map_controller.dart';
import '../ui/map_ui_state.dart';

final mapControllerProvider = NotifierProvider.autoDispose<MapController, MapUiState>(
  () {
    return MapController();
  },
);
