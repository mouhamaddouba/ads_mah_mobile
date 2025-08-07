import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/categories_repository_impl.dart';
import '../domain/repositories/categories_repository.dart';
import 'categories_remote_data_source_provider.dart';

final categoriesRepositoryProvider = Provider.autoDispose<CategoriesRepository>(
  (ref) {
    final categoriesRemoteDataSource = ref.read(
      categoriesRemoteDataSourceProvider,
    );

    return CategoriesRepositoryImpl(
      remoteDataSource: categoriesRemoteDataSource,
    );
  },
);
