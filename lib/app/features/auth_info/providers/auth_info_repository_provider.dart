import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/auth_info_repository_impl.dart';
import '../domain/repositories/auth_info_repository.dart';
import 'auth_info_remote_data_source_provider.dart';

final authInfoRepositoryProvider = Provider.autoDispose<AuthInfoRepository>(
  (ref) {
    final authInfoRemoteDataSource = ref.read(
      authInfoRemoteDataSourceProvider,
    );

    final service = ref.read(
      authServiceProvider,
    );

    return AuthInfoRepositoryImpl(
      remoteDataSource: authInfoRemoteDataSource,
      service: service,
    );
  },
);
