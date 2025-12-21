import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../image_cropper_controller.dart';
import '../ui/image_cropper_ui_state.dart';

final imageCropperControllerProvider =
    NotifierProvider.autoDispose<ImageCropperController, ImageCropperUiState>(
  () {
    return ImageCropperController();
  },
);