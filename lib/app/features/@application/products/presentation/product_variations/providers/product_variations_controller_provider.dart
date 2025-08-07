import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../product_variations_controller.dart';
import '../ui/product_variations_ui_state.dart';

final productVariationsControllerProvider = NotifierProvider.autoDispose<ProductVariationsController, ProductVariationsUiState>(
  () {
    return ProductVariationsController();
  },
);
