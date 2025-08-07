import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/category_types_get_all_use_case.dart';
import 'category_types_repository_provider.dart';

final categoryTypesGetAllUseCaseProvider = Provider.autoDispose<CategoryTypesGetAllUseCase>(
  (ref) {
    final categoryTypesRepository = ref.read(
      categoryTypesRepositoryProvider,
    );
    return CategoryTypesGetAllUseCase(
      repository: categoryTypesRepository,
    );
  },
);
