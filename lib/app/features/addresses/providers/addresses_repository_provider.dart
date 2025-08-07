import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/addresses_repository_impl.dart';
import '../domain/repositories/addresses_repository.dart';
import 'addresses_remote_data_source_provider.dart';

final addressesRepositoryProvider = Provider.autoDispose<AddressesRepository>(
  (ref) {
    final addressesRemoteDataSource = ref.read(
      addressesRemoteDataSourceProvider,
    );

    return AddressesRepositoryImpl(
      remoteDataSource: addressesRemoteDataSource,
    );
  },
);
