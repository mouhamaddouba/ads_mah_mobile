import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/entities/download_info.dart';
import 'ui/download_manager_ui_state.dart';

class DownloadManagerController extends AutoDisposeNotifier<DownloadManagerUiState> {
  static final Map<String, CancelToken> cancellationTokens = {};

  @override
  DownloadManagerUiState build() {
    ///region Lifecycle

    final state = _onInit();

    ref.onResume(
      () {
        _onResume();
      },
    );

    ref.onCancel(
      () {
        _onCancel();
      },
    );

    ref.onDispose(
      () {
        _onDispose();
      },
    );

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle

  DownloadManagerUiState _onInit() {
    final downloadsInfoMap = getDownloadsInfoMap();

    return DownloadManagerUiState.defaultObj().copyWith(
      downloadsInfoMap: downloadsInfoMap,
    );
  }

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> storeDownloadInfo({
    required String url,
    required String mediaId,
    required String fileName,
    required String path,
    int? sent,
    int? total,
    bool? isDownloading,
    bool? isPaused,
    required CancelToken cancelToken,
  }) async {
    DownloadManagerController.cancellationTokens[mediaId] = cancelToken;

    final downloadsInfoMap = getDownloadsInfoMap();

    final storedDownloadInfo = downloadsInfoMap[mediaId];

    final downloadInfo = DownloadInfo(
      url: url,
      mediaId: mediaId,
      fileName: fileName,
      path: path,
      sent: sent ?? storedDownloadInfo?.sent ?? 0,
      total: total ?? storedDownloadInfo?.total ?? 0,
      isDownloading: isDownloading ?? storedDownloadInfo?.isDownloading ?? false,
      isPaused: isPaused ?? storedDownloadInfo?.isPaused ?? false,
    );

    downloadsInfoMap[mediaId] = storedDownloadInfo?.copyWith(
          url: url,
          mediaId: mediaId,
          fileName: fileName,
          path: path,
          sent: sent,
          total: total,
          isDownloading: isDownloading,
          isPaused: isPaused,
        ) ??
        downloadInfo;

    final appStorage = ref.read(
      appStorageProvider,
    );

    await appStorage.write(
      key: AppStorageKeys.mediasDownloadingInfo,
      value: jsonEncode(
        downloadsInfoMap,
      ),
    );

    // downloadInfo.log();

    state = state.copyWith(
      downloadsInfoMap: downloadsInfoMap,
    );
  }

  Future<void> remove({
    required String mediaId,
  }) async {
    final downloadsInfoMap = getDownloadsInfoMap();

    downloadsInfoMap.remove(
      mediaId,
    );

    final appStorage = ref.read(
      appStorageProvider,
    );

    await appStorage.write(
      key: AppStorageKeys.mediasDownloadingInfo,
      value: jsonEncode(
        downloadsInfoMap,
      ),
    );
  }

  Map<String, DownloadInfo> getDownloadsInfoMap() {
    final appStorage = ref.read(
      appStorageProvider,
    );

    final initialMap = <String, dynamic>{};

    final downloadsInfoString = appStorage.read(
      key: AppStorageKeys.mediasDownloadingInfo,
      defaultValue: jsonEncode(
        initialMap,
      ),
    );

    final downloadsInfoMap = jsonDecode(
      downloadsInfoString,
    ) as Map<String, dynamic>;

    final downloads = downloadsInfoMap.entries
        .map(
          (entry) => MapEntry(
            entry.key,
            DownloadInfo.fromJson(
              entry.value,
            ),
          ),
        )
        .toList();

    return Map.fromEntries(
      downloads,
    );
  }

  DownloadInfo? getDownloadInfo({
    required String mediaId,
  }) {
    final downloadsInfoMap = getDownloadsInfoMap();

    return downloadsInfoMap[mediaId];
  }

  Future<void> pauseDownload({
    required String mediaId,
    required CancelToken? cancelToken,
    void Function()? onPause,
  }) async {
    final appStorage = ref.read(
      appStorageProvider,
    );

    final downloadsInfoMap = getDownloadsInfoMap();

    final storedDownloadInfo = downloadsInfoMap[mediaId];

    if (storedDownloadInfo != null) {
      cancelToken?.cancel(
        'User paused the download',
      );

      downloadsInfoMap[mediaId] = storedDownloadInfo.copyWith(
        isDownloading: false,
        isPaused: true,
      );

      await appStorage.write(
        key: AppStorageKeys.mediasDownloadingInfo,
        value: jsonEncode(
          downloadsInfoMap,
        ),
      );

      onPause?.call();
    }

    state = state.copyWith(
      downloadsInfoMap: downloadsInfoMap,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
