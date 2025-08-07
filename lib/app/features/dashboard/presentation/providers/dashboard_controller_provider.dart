import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../dashboard_controller.dart';
import '../ui/dashboard_ui_state.dart';

final dashboardControllerProvider = NotifierProvider<DashboardController, DashboardUiState>(
  () {
    return DashboardController();
  },
);
