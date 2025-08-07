import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../product_details_controller.dart';
import '../ui/product_details_ui_state.dart';

final productDetailsControllerProvider = NotifierProvider.autoDispose<ProductDetailsController, ProductDetailsUiState>(
  () {
    return ProductDetailsController();
  },
);
