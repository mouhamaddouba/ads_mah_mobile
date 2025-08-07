import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/reviews_repository_impl.dart';
import '../domain/repositories/reviews_repository.dart';
import 'reviews_remote_data_source_provider.dart';

final reviewsRepositoryProvider = Provider.autoDispose<ReviewsRepository>(
  (ref) {
    final reviewsRemoteDataSource = ref.read(
      reviewsRemoteDataSourceProvider,
    );

    return ReviewsRepositoryImpl(
      remoteDataSource: reviewsRemoteDataSource,
    );
  },
);
