import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/products_repository_impl.dart';
import '../domain/repositories/products_repository.dart';
import 'products_remote_data_source_provider.dart';

final productsRepositoryProvider = Provider.autoDispose<ProductsRepository>(
  (ref) {
    final productsRemoteDataSource = ref.read(
      productsRemoteDataSourceProvider,
    );

    return ProductsRepositoryImpl(
      remoteDataSource: productsRemoteDataSource,
    );
  },
);
