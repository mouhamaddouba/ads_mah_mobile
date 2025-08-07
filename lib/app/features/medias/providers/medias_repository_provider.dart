import 'package:ads_mah_mobile/app/features/medias/providers/medias_remote_data_source_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/medias_repository_impl.dart';
import '../domain/repositories/medias_repository.dart';
import 'medias_local_data_source_provider.dart';

final mediasRepositoryProvider = Provider.autoDispose<MediasRepository>(
  (ref) {
    final mediasLocalDataSource = ref.read(
      mediasLocalDataSourceProvider,
    );

    final mediasRemoteDataSource = ref.read(
      mediasRemoteDataSourceProvider,
    );

    return MediasRepositoryImpl(
      localDataSource: mediasLocalDataSource,
      remoteDataSource: mediasRemoteDataSource,
    );
  },
);
