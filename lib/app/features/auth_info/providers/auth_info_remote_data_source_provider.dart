import 'package:ads_mah_mobile/app/core/network/api_caller_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../auth/providers/auth_service_provider.dart';
import '../data/data_sources/auth_info_remote_data_source.dart';

final authInfoRemoteDataSourceProvider = Provider.autoDispose<AuthInfoRemoteDataSource>(
  (ref) {
    final apiCaller = ref.read(
      apiCallerProvider,
    );

    final authService = ref.read(
      authServiceProvider,
    );

    return AuthInfoRemoteDataSourceImpl(
      apiCaller: apiCaller,
      authService: authService,
    );
  },
);
