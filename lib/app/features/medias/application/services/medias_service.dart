import 'dart:async';
import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller_provider.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/notifications/constants/notifications_constants.dart';
import 'package:ads_mah_mobile/app/core/notifications/notifications_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_file_utils.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/downloads/domain/entities/download_info.dart';
import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/use_cases/medias_delete_use_case.dart';
import 'package:easy_debounce/easy_throttle.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../downloads/presentation/providers/download_manager_controller_provider.dart';
import '../../core/utils/medias_utils.dart';
import '../../providers/medias_delete_use_case_provider.dart';

class MediasService {
  static MediasService? _instance;

  final Ref ref;

  MediasService._({
    required this.ref,
  });

  static MediasService getInstance({
    required Ref ref,
  }) {
    _instance ??= MediasService._(
      ref: ref,
    );

    return _instance!;
  }

  Future<List<Media>> download({
    required List<Media> medias, // For many files and one cancellation token
    String? directoryPath, // files/app, Subjects/SubjectId, Categories, etc....
    String? populatedFullUrlPath, // Useful when list contains one media specially from notifications
    bool withNotifications = false,
    bool withLoading = false,
    required CancelToken cancelToken,
    bool byChunks = false, // Only for large files and need to study use-case
    String Function(
      String text,
    )? replaceFunction,
    StreamController<DataState<String>>? downloadStreamController,
    void Function(
      int sent,
      int total,
    )? onReceiveProgress,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
  }) async {
    void handleDone() {
      if (downloadStreamController != null) {
        downloadStreamController.add(
          // TODO: Translation
          DataState<String>.done(
            data: 'Done',
            key: '',
            message: '',
          ),
        );
      }
    }

    if (withLoading) {
      ref.showLoading(
        title: null,
      );
    }

    final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
    if (!isConnected) {
      return [];
    }

    directoryPath ??= AppFileUtils.appDirectoryPath;

    if (medias.isEmpty) {
      handleDone();

      return [];
    }

    if (withLoading) {
      ref.showLoading(
        title: null,
      );
    }

    final mediasToDownload = <Media>[];

    for (var media in medias) {
      var fullUrlPath = populatedFullUrlPath ??
          MediasUtils.getFullUrlPath(
            media: media,
            replaceFunction: replaceFunction,
          );

      final pathToSave = MediasUtils.getPathToSave(
        directoryPath: directoryPath,
        fullUrlPath: fullUrlPath,
      );

      final isFileExisted = await pathToSave.isFileExisted;
      if (!isFileExisted) {
        mediasToDownload.add(
          media,
        );
      }
    }

    if (mediasToDownload.isEmpty) {
      handleDone();
      return [];
    }

    final authService = ref.read(
      authServiceProvider,
    );

    final token = await authService.token;

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    final downloadedMedias = <Media>[];
    var title = '';

    final downloadsOperations = <Future>[];

    for (var index = 0; index < mediasToDownload.length; index++) {
      final media = mediasToDownload[index];

      final fullUrlPath = populatedFullUrlPath ??
          MediasUtils.getFullUrlPath(
            media: media,
            replaceFunction: replaceFunction,
          );

      final pathToSave = MediasUtils.getPathToSave(
        directoryPath: directoryPath,
        fullUrlPath: fullUrlPath,
      );

      final url = media.fullUrl.toResourcesUploadsUrl;

      // TODO: Translation
      title = 'Downloading (${index + 1} / ${mediasToDownload.length})';

      var sentTracker = 0;
      var totalTracker = 0;
      var progressTracker = 0.0;

      final downloadOperation = apiCaller.downloadFile(
        token: token,
        url: url,
        data: {},
        queryParameters: {},
        pathToSave: pathToSave,
        cancelToken: cancelToken,
        byChunks: byChunks,
        onSuccess: (dynamic data) async {
          downloadedMedias.add(
            media,
          );

          // if (media.isEncrypted || EnvUiConfigs.isForcedEncrypted) {
          //   final authService = ref.read(
          //     authServiceProvider,
          //   );
          //
          //   final userId = await authService.id;
          //
          //   await ContentEncryptionUtils.encryptFileByUserId(
          //     userId: userId,
          //     filePath: pathToSave,
          //   );
          // }

          _storeDownloadInfo(
            url: url,
            mediaId: media.id,
            fileName: media.name,
            path: pathToSave,
            isDownloading: false,
            cancelToken: cancelToken,
          );

          await MediasUtils.storeMediaPath(
            mediaId: media.id,
            path: pathToSave,
          );
        },
        onError: (
          String? key,
          String errorMessage,
        ) {
          if (withNotifications) {
            _showNotification(
              media: media,
              directoryPath: directoryPath ?? '',
              fullUrlPath: populatedFullUrlPath ?? '',
              sent: sentTracker,
              total: totalTracker,
              isInProgress: false,
            );
          }

          _storeDownloadInfo(
            url: url,
            mediaId: media.id,
            fileName: media.name,
            path: pathToSave,
            isDownloading: false,
            cancelToken: cancelToken,
          );

          if (withLoading) {
            ref.hideLoading();
          }

          onError(
            key,
            errorMessage,
          );
        },
        onReceiveProgress: (int sent, int total) {
          sentTracker = sent;
          totalTracker = total;
          progressTracker = MediasUtils.getProgress(
            sent: sent,
            total: total,
          );

          if (withNotifications) {
            _showNotification(
              media: media,
              directoryPath: directoryPath ?? '',
              fullUrlPath: populatedFullUrlPath ?? '',
              sent: sent,
              total: total,
              isInProgress: true,
            );
          }

          _storeDownloadInfo(
            url: url,
            mediaId: media.id,
            fileName: media.name,
            path: pathToSave,
            sent: sent,
            total: total,
            isDownloading: true,
            cancelToken: cancelToken,
          );

          onReceiveProgress?.call(
            sent,
            total,
          );

          final progressMessage = MediasUtils.getProgressMessage(
            title: title,
            fileName: media.name,
            sent: sent,
            total: total,
          );

          if (withLoading) {
            ref.showLoading(
              title: null,
              description: progressMessage,
            );
          }

          if (downloadStreamController != null) {
            downloadStreamController.add(
              DataState<String>.loading(
                data: progressMessage,
              ),
            );
          }
        },
      );

      downloadsOperations.add(
        downloadOperation,
      );
    }

    await Future.wait(
      downloadsOperations,
    );

    if (withLoading) {
      ref.hideLoading();
    }

    handleDone();

    return downloadedMedias;
  }

  Future<void> upload({
    required XFile file,
    required Function(
      Media media,
    ) onSuccess,
    required Function(
      String? key,
      String errorMessage,
    ) onError,
    required Function(
      int sent,
      int total,
    ) onSendProgress,
    StreamController<DataState<String>>? uploadStreamController,
    required CancelToken cancelToken,
    required bool isProtected,
    required bool isEncrypted,
    required bool isPublic,
  }) async {
    final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
    if (!isConnected) {
      return;
    }

    final authService = ref.read(
      authServiceProvider,
    );

    final token = await authService.token;

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    final fileData = await MultipartFile.fromFile(
      file.path,
      filename: file.path
          .split(
            '/',
          )
          .last,
    );

    final formData = FormData.fromMap(
      {
        'file': fileData,
        'isProtected': isProtected.toString(),
        'isEncrypted': isEncrypted.toString(),
        'isPublic': isPublic.toString(),
      },
    );

    await apiCaller.uploadFile(
      token: token,
      url: AppUrls.upload(),
      data: formData,
      queryParameters: {},
      cancelToken: cancelToken,
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<MediaDto>(
          data,
          MediaDto.fromJson,
        );

        if (networkResponse.isSuccess && networkResponse.data != null) {
          final media = networkResponse.data!.toDomain;

          onSuccess(
            media,
          );
        }
      },
      onError: onError,
      onSendProgress: onSendProgress,
    );
  }

  Future<bool> deleteWithRelatedFile({
    required List<Media?> medias,
  }) async {
    final mediasDeleteUseCase = ref.read(
      mediasDeleteUseCaseProvider,
    );

    final result = await mediasDeleteUseCase.call(
      Params(
        medias: medias,
      ),
    );

    Failure? resultFailure;

    result.fold(
      (Failure failure) {
        resultFailure = failure;
      },
      (DataState<Unit> dataState) {},
    );

    return resultFailure != null;
  }

  Future<void> _storeDownloadInfo({
    required String url,
    required String mediaId,
    required String fileName,
    required String path,
    int? sent,
    int? total,
    bool? isDownloading,
    required CancelToken cancelToken,
  }) async {
    final downloadManagerController = ref.read(
      downloadManagerControllerProvider.notifier,
    );

    downloadManagerController.storeDownloadInfo(
      url: url,
      mediaId: mediaId,
      fileName: fileName,
      path: path,
      sent: sent,
      total: total,
      isDownloading: isDownloading,
      cancelToken: cancelToken,
    );
  }

  Future<DownloadInfo?> _getDownloadInfo({
    required String mediaId,
  }) async {
    final downloadManagerController = ref.read(
      downloadManagerControllerProvider.notifier,
    );

    return downloadManagerController.getDownloadInfo(
      mediaId: mediaId,
    );
  }

  Timer? updateNotificationTimer;

  Future<void> _showNotification({
    required Media media,
    required String directoryPath,
    required String fullUrlPath,
    required int sent,
    required int total,
    required bool isInProgress,
  }) async {
    final isDone = MediasUtils.isDoneProgress(
      sent: sent,
      total: total,
    );

    if (isDone || !isInProgress) {
      _updateProgressNotification(
        media: media,
        directoryPath: directoryPath,
        fullUrlPath: fullUrlPath,
        sent: sent,
        total: total,
        isInProgress: isInProgress,
      );

      return;
    }

    EasyThrottle.throttle(
      'notification_${media.id}',
      const Duration(
        milliseconds: 1000,
      ),
      () {
        _updateProgressNotification(
          media: media,
          directoryPath: directoryPath,
          fullUrlPath: fullUrlPath,
          sent: sent,
          total: total,
          isInProgress: isInProgress,
        );
      },
    );
  }

  Future<void> _updateProgressNotification({
    required Media media,
    required String directoryPath,
    required String fullUrlPath,
    required int sent,
    required int total,
    required bool isInProgress,
  }) async {
    final progress = MediasUtils.getProgress(
      sent: sent,
      total: total,
    );

    final isDone = progress == 100.0;

    final downloadProgressMessage = MediasUtils.getDownloadProgressMessage(
      sent: sent,
      total: total,
    );

    if (isDone) {
      NotificationsUtils.create(
        id: media.id.hashCode,
        title: media.name,
        body: 'Downloaded successfully',
      );

      return;
    }

    NotificationsUtils.progress(
      id: media.id.hashCode,
      title: media.name,
      body: downloadProgressMessage,
      payload: {
        NotificationsConstants.payloadMediaKey: jsonEncode(
          media.toJson(),
        ),
        NotificationsConstants.payloadDownloadDirectoryPathKey: directoryPath,
        NotificationsConstants.payloadFullUrlPathKey: fullUrlPath,
      },
      progress: progress,
      isInProgress: isInProgress,
    );
  }
}
