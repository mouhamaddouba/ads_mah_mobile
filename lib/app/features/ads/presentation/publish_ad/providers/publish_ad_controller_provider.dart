import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../publish_ad_controller.dart';
import '../ui/publish_ad_ui_state.dart';

final publishAdControllerProvider = NotifierProvider.autoDispose<PublishAdController, PublishAdUiState>(
  () {
    return PublishAdController();
  },
);