import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/categories_get_all_use_case.dart';
import 'categories_repository_provider.dart';

final categoriesGetAllUseCaseProvider = Provider.autoDispose<CategoriesGetAllUseCase>(
  (ref) {
    final categoriesRepository = ref.read(
      categoriesRepositoryProvider,
    );
    return CategoriesGetAllUseCase(
      repository: categoriesRepository,
    );
  },
);
