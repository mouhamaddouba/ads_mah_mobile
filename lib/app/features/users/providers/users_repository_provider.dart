import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/users_repository_impl.dart';
import '../domain/repositories/users_repository.dart';
import 'users_local_data_source_provider.dart';
import 'users_remote_data_source_provider.dart';

final usersRepositoryProvider = Provider.autoDispose<UsersRepository>(
  (ref) {
    final usersRemoteDataSource = ref.read(
      usersRemoteDataSourceProvider,
    );

    final usersLocalDataSource = ref.read(
      usersLocalDataSourceProvider,
    );

    return UsersRepositoryImpl(
      remoteDataSource: usersRemoteDataSource,
      localDataSource: usersLocalDataSource,
    );
  },
);
