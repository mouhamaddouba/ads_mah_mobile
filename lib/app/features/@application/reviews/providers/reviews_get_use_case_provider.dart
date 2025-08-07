import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/reviews_get_use_case.dart';
import 'reviews_repository_provider.dart';

final reviewsGetUseCaseProvider = Provider.autoDispose<ReviewsGetUseCase>(
  (ref) {
    final reviewsRepository = ref.read(
      reviewsRepositoryProvider,
    );

    return ReviewsGetUseCase(
      repository: reviewsRepository,
    );
  },
);
