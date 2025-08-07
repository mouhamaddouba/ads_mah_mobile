import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/fields_repository_impl.dart';
import '../domain/repositories/fields_repository.dart';
import 'fields_remote_data_source_provider.dart';

final fieldsRepositoryProvider = Provider.autoDispose<FieldsRepository>(
  (ref) {
    final fieldsRemoteDataSource = ref.read(
      fieldsRemoteDataSourceProvider,
    );

    return FieldsRepositoryImpl(
      remoteDataSource: fieldsRemoteDataSource,
    );
  },
);
