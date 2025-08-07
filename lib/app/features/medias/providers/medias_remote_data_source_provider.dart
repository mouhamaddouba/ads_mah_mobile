import 'package:ads_mah_mobile/app/core/network/api_caller_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/data_sources/medias_remote_data_source.dart';

final mediasRemoteDataSourceProvider = Provider.autoDispose<MediasRemoteDataSource>(
  (ref) {
    final apiCaller = ref.read(
      apiCallerProvider,
    );

    final authService = ref.read(
      authServiceProvider,
    );

    return MediasRemoteDataSourceImpl(
      apiCaller: apiCaller,
      authService: authService,
    );
  },
);
