import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../description_image_sheet_controller.dart';
import '../ui/description_image_sheet_ui_state.dart';

final descriptionImageSheetControllerProvider = NotifierProvider.autoDispose<DescriptionImageSheetController, DescriptionImageSheetUiState>(
  () {
    return DescriptionImageSheetController();
  },
);
