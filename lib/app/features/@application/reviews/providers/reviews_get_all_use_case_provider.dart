import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/reviews_get_all_use_case.dart';
import 'reviews_repository_provider.dart';

final reviewsGetAllUseCaseProvider = Provider.autoDispose<ReviewsGetAllUseCase>(
  (ref) {
    final reviewsRepository = ref.read(
      reviewsRepositoryProvider,
    );

    return ReviewsGetAllUseCase(
      repository: reviewsRepository,
    );
  },
);
