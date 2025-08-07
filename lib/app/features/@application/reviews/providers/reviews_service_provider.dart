import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../application/reviews_service.dart';

final reviewsServiceProvider = Provider.autoDispose<ReviewsService>(
  (ref) {
    return ReviewsService(
      ref: ref,
    );
  },
);
