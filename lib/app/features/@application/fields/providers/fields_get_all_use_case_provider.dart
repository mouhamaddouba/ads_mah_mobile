import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/fields_get_all_use_case.dart';
import 'fields_repository_provider.dart';

final fieldsGetAllUseCaseProvider = Provider.autoDispose<FieldsGetAllUseCase>(
  (ref) {
    final fieldsRepository = ref.read(
      fieldsRepositoryProvider,
    );
    return FieldsGetAllUseCase(
      repository: fieldsRepository,
    );
  },
);
