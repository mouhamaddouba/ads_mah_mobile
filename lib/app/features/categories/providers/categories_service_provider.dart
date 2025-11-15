import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../categories_service.dart';

final categoriesServiceProvider = Provider.autoDispose<CategoriesService>(
  (
    Ref ref,
  ) {
    return CategoriesService(
      ref: ref,
    );
  },
);