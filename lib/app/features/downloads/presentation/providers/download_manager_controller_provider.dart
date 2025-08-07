import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../download_manager_controller.dart';
import '../ui/download_manager_ui_state.dart';

final downloadManagerControllerProvider = NotifierProvider.autoDispose<DownloadManagerController, DownloadManagerUiState>(
  () {
    return DownloadManagerController();
  },
);
