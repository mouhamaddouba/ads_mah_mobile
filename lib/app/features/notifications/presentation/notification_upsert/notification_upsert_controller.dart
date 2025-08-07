import 'package:dio/dio.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/features/medias/providers/medias_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';

import '../../domain/entities/notification.dart';
import 'ui/notification_upsert_ui_state.dart';

class NotificationUpsertController extends AutoDisposeNotifier<NotificationUpsertUiState> {
  @override
  NotificationUpsertUiState build() {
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

  NotificationUpsertUiState _onInit() => NotificationUpsertUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required String? id,
  }) {
    state = state.copyWith(
      id: id,
    );
  }

  // Future<void> upsert({
  //   required Notification notification,
  //   required Future<void> Function(
  //     String message,
  //     DialogTypeEnum dialogTypeEnum,
  //   ) onFailure,
  //   required void Function(
  //     String message,
  //   ) onSuccess,
  // }) async {
  //   final localizations = ref.read(
  //     appLocalizationsProvider,
  //   );
  //
  //   ref.showLoading(
  //     title: localizations.pleaseWait,
  //   );
  //
  //   final notificationsUpsertUseCase = ref.read(
  //     notificationsUpsertUseCaseProvider,
  //   );
  //
  //   final result = await notificationsUpsertUseCase.call(
  //     Params(
  //       id: state.id,
  //       title: state.title,
  //       levelId: state.level!.id,
  //       file: state.file!,
  //     ),
  //   );
  //
  //   await result.fold(
  //     (Failure failure) async {
  //       ref.hideLoading();
  //
  //       await onFailure(
  //         failure.message,
  //         DialogTypeEnum.error,
  //       );
  //     },
  //     (DataState<Notification> dataState) async {
  //       ref.hideLoading();
  //
  //       onSuccess(
  //         dataState.message.isNullOrEmpty ? localizations.operationIsDone : dataState.message!,
  //       );
  //     },
  //   );
  // }

  void updateTitle({
    required String value,
  }) {
    if (value == state.title) {
      return;
    }

    state = state.copyWith(
      title: value,
    );
  }
  void updateContent({
    required String value,
  }) {
    if (value == state.title) {
      return;
    }

    state = state.copyWith(
      content: value,
    );
  }

  // void updateLevel({
  //   required Level? value,
  // }) {
  //   if (value == state.level) {
  //     return;
  //   }
  //
  //   state = state.copyWith(
  //     level: value,
  //   );
  // }

  // Future<void> upload({
  //   required List<XFile> files,
  //   required Future<void> Function(
  //     String message,
  //     DialogTypeEnum dialogTypeEnum,
  //   ) onFailure,
  //   required void Function(
  //     Media media,
  //   ) onSuccess,
  // }) async {
  //   if (files.length != 1) {
  //     return;
  //   }
  //
  //   final service = ref.read(
  //     mediasServiceProvider,
  //   );
  //
  //   state = state.copyWith(
  //     isUploading: true,
  //   );
  //
  //   final result = await service.upload(
  //     file: files.first,
  //     onSuccess: (
  //       Media media,
  //     ) async {
  //       state = state.copyWith(
  //         notification: state.notification.copyWith(
  //           file: media,
  //         ),
  //         isUploading: false,
  //       );
  //
  //       onSuccess(
  //         media,
  //       );
  //     },
  //     onError: (
  //       String? key,
  //       String errorMessage,
  //     ) {
  //       state = state.copyWith(
  //         isUploading: false,
  //       );
  //
  //       onFailure(
  //         errorMessage,
  //         DialogTypeEnum.error,
  //       );
  //     },
  //     onSendProgress: (
  //       int sent,
  //       int total,
  //     ) {
  //       state = state.copyWith(
  //         sentFromUploadingFile: sent,
  //         totalFromUploadingFile: total,
  //       );
  //     },
  //     cancelToken: CancelToken(),
  //     isProtected: false,
  //     isEncrypted: false,
  //     isPublic: false,
  //   );
  // }

  void updateFile({
    required Media value,
  }) {
    if (value == state.file) {
      return;
    }

    state = state.copyWith(
      file: value,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
