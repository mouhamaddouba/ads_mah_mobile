import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/products_get_use_case.dart';
import 'products_repository_provider.dart';

final productsGetUseCaseProvider = Provider.autoDispose<ProductGetUseCase>(
  (ref) {
    final productsRepository = ref.read(
      productsRepositoryProvider,
    );
    return ProductGetUseCase(
      repository: productsRepository,
    );
  },
);
