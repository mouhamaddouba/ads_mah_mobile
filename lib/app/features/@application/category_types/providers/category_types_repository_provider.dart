import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/category_types_repository_impl.dart';
import '../domain/repositories/category_types_repository.dart';
import 'category_types_remote_data_source_provider.dart';

final categoryTypesRepositoryProvider = Provider.autoDispose<CategoryTypesRepository>(
  (ref) {
    final categoryTypesRemoteDataSource = ref.read(
      categoryTypesRemoteDataSourceProvider,
    );

    return CategoryTypesRepositoryImpl(
      remoteDataSource: categoryTypesRemoteDataSource,
    );
  },
);
