import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/knowledge_bases_get_all_use_case.dart';
import 'knowledge_bases_repository_provider.dart';

final knowledgeBasesGetAllUseCaseProvider = Provider.autoDispose<KnowledgeBasesGetAllUseCase>(
  (ref) {
    final knowledgeBasesRepository = ref.read(
      knowledgeBasesRepositoryProvider,
    );

    return KnowledgeBasesGetAllUseCase(
      repository: knowledgeBasesRepository,
    );
  },
);
