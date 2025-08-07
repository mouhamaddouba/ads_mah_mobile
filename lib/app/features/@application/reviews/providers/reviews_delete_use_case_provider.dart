import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/reviews_delete_use_case.dart';
import 'reviews_repository_provider.dart';

final reviewsDeleteUseCaseProvider = Provider.autoDispose<ReviewsDeleteUseCase>(
  (ref) {
    final reviewsRepository = ref.read(
      reviewsRepositoryProvider,
    );

    return ReviewsDeleteUseCase(
      repository: reviewsRepository,
    );
  },
);
