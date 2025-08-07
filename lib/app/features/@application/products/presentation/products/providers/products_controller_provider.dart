import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../products_controller.dart';
import '../ui/products_ui_state.dart';

final productsControllerProvider = NotifierProvider.autoDispose<ProductsController, ProductsUiState>(
  () {
    return ProductsController();
  },
);
