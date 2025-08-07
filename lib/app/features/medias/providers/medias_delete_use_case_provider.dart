import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/medias_delete_use_case.dart';
import 'medias_repository_provider.dart';

final mediasDeleteUseCaseProvider = Provider.autoDispose<MediasDeleteUseCase>(
  (ref) {
    final repository = ref.read(
      mediasRepositoryProvider,
    );

    return MediasDeleteUseCase(
      repository: repository,
    );
  },
);
