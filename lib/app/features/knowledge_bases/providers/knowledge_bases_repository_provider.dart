import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/knowledge_bases_repository_impl.dart';
import '../domain/repositories/knowledge_bases_repository.dart';
import 'knowledge_bases_remote_data_source_provider.dart';

final knowledgeBasesRepositoryProvider = Provider.autoDispose<KnowledgeBasesRepository>(
  (ref) {
    final knowledgeBasesRemoteDataSource = ref.read(
      knowledgeBasesRemoteDataSourceProvider,
    );

    return KnowledgeBasesRepositoryImpl(
      remoteDataSource: knowledgeBasesRemoteDataSource,
    );
  },
);
