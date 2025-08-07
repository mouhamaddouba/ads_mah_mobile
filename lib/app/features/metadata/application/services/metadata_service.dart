import 'dart:async';

import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/metadata_remote_data_source_provider.dart';

class MetadataService {
  static MetadataService? _instance;

  final Ref ref;

  MetadataService._({
    required this.ref,
  });

  static MetadataService getInstance({
    required Ref ref,
  }) {
    _instance ??= MetadataService._(
      ref: ref,
    );

    return _instance!;
  }

  Future<bool> init() async {
    final appStorage = ref.read(
      appStorageProvider,
    );

    final isKeyExisted = await appStorage.containsKeySecure(
      key: AppStorageKeys.support,
    );

    if (isKeyExisted) {
      return true;
    }

    final metadataRemoteDataSource = ref.read(
      metadataRemoteDataSourceProvider,
    );

    final remoteDataState = await metadataRemoteDataSource.get();

    if (remoteDataState == null) {
      return false;
    }

    final metadataResponseDto = remoteDataState.data;

    final jsonData = metadataResponseDto.toJson();

    await appStorage.writeSecure<Map<String, dynamic>>(
      key: AppStorageKeys.support,
      value: jsonData,
    );

    return true;
  }
}
