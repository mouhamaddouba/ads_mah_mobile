import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../reviews_controller.dart';
import '../ui/reviews_ui_state.dart';

final reviewsControllerProvider = NotifierProvider.autoDispose<ReviewsController, ReviewsUiState>(
  () {
    return ReviewsController();
  },
);
