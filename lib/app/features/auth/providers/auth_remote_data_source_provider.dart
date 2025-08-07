import 'package:ads_mah_mobile/app/core/network/api_caller_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/data_sources/auth_remote_data_source.dart';

final authRemoteDataSourceProvider = Provider.autoDispose<AuthRemoteDataSource>(
  (ref) {
    final apiCaller = ref.read(
      apiCallerProvider,
    );

    return AuthRemoteDataSourceImpl(
      apiCaller: apiCaller,
    );
  },
);
