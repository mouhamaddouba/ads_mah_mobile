import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../image_editor_controller.dart';
import '../ui/image_editor_ui_state.dart';

final imageEditorControllerProvider = NotifierProvider.autoDispose<ImageEditorController, ImageEditorUiState>(
  () {
    return ImageEditorController();
  },
);
