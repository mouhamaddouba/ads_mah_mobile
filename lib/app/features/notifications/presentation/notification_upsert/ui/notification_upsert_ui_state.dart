import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import '../../../domain/entities/notification.dart';

class NotificationUpsertUiState {
  final String? id;
  final bool isLoading;
  final String title;
  final String content;
  final Notification notification;
  final Media? file;
  final bool isUploading;
  final int sentFromUploadingFile;
  final int totalFromUploadingFile;

  NotificationUpsertUiState({
    required this.id,
    required this.isLoading,
    required this.title,
    required this.content,
    required this.notification,
    required this.file,
    required this.isUploading,
    required this.sentFromUploadingFile,
    required this.totalFromUploadingFile,
  });

  NotificationUpsertUiState.defaultObj()
      : this(
          id: null,
          isLoading: true,
          title: '',
    content: '',
          notification: Notification.defaultObj(),
          file: null,
          isUploading: false,
          sentFromUploadingFile: 0,
          totalFromUploadingFile: 0,
        );

  NotificationUpsertUiState copyWith({
    String? id,
    bool? isLoading,
    String? title,
    String? content,
    Notification? notification,
    Media? file,
    bool? isUploading,
    int? sentFromUploadingFile,
    int? totalFromUploadingFile,
  }) =>
      NotificationUpsertUiState(
        id: id ?? this.id,
        isLoading: isLoading ?? this.isLoading,
        title: title ?? this.title,
        content: content ?? this.content,
        notification: notification ?? this.notification,
        file: file ?? this.file,
        isUploading: isUploading ?? this.isUploading,
        sentFromUploadingFile: sentFromUploadingFile ?? this.sentFromUploadingFile,
        totalFromUploadingFile: totalFromUploadingFile ?? this.totalFromUploadingFile,
      );
}
