import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/settings_repository_impl.dart';
import '../domain/repositories/settings_repository.dart';
import 'settings_remote_data_source_provider.dart';

final settingsRepositoryProvider = Provider.autoDispose<SettingsRepository>(
  (ref) {
    final settingsRemoteDataSource = ref.read(
      settingsRemoteDataSourceProvider,
    );

    return SettingsRepositoryImpl(
      remoteDataSource: settingsRemoteDataSource,
    );
  },
);
