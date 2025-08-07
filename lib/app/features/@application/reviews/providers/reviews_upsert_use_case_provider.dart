import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/reviews_upsert_use_case.dart';
import 'reviews_repository_provider.dart';

final reviewsUpsertUseCaseProvider = Provider.autoDispose<ReviewsUpsertUseCase>(
  (ref) {
    final reviewsRepository = ref.read(
      reviewsRepositoryProvider,
    );

    return ReviewsUpsertUseCase(
      repository: reviewsRepository,
    );
  },
);
