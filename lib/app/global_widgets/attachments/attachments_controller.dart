import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/utils/media/app_image_video_utils.dart';
import '../../features/ads/core/values/constants/ads_constants.dart';
import '../../features/medias/domain/entities/media.dart';
import '../../features/medias/providers/medias_service_provider.dart';
import '../app_default_dialog_widget.dart';
import 'ui/attachments_ui_state.dart';

class AttachmentsController extends AutoDisposeNotifier<AttachmentsUiState> {
  @override
  AttachmentsUiState build() {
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

  AttachmentsUiState _onInit() => const AttachmentsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady() {}

  Future<void> upload({
    required List<XFile> files,
    required void Function(
      Media media,
    ) onSuccess,
    required Function(
      int sent,
      int total,
    ) onSendProgress,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (files.length != 1) {
      return;
    }

    var fileToUpload = files.first;

    final fileExtension = fileToUpload.path.split('.').last.toLowerCase();
    final isImage = ['jpg', 'jpeg', 'png', 'webp', 'heic'].contains(fileExtension);

    if (isImage) {
      final webp = await AppImageVideoUtils.xFileToWebpXFileWithCompress(
        originalFile: fileToUpload,
        maxWidth: AdsConstants.webpMaxImageWidth,
        maxHeight: AdsConstants.webpMaxImageHeight,
      );

      if (webp != null) {
        fileToUpload = webp;
      }
    }

    final service = ref.read(
      mediasServiceProvider,
    );

    final result = await service.upload(
      file: fileToUpload,
      onSuccess: (
        Media media,
      ) async {
        onSuccess(
          media,
        );
      },
      onError: (
        String? key,
        String errorMessage,
      ) {
        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
      onSendProgress: (
        int sent,
        int total,
      ) async {
        onSendProgress(
          sent,
          total,
        );
      },
      cancelToken: CancelToken(),
      isProtected: false,
      isEncrypted: false,
      isPublic: false,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
