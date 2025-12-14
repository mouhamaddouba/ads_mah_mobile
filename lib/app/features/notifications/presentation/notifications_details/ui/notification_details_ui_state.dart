import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';

import '../../../domain/entities/notification.dart';

class NotificationDetailsUiState {
  final bool isLoading;
  final Notification notification;
  final String id;

  NotificationDetailsUiState({
    required this.isLoading,
    required this.notification,
    required this.id,
  });

  NotificationDetailsUiState.defaultObj()
      : this(
          isLoading: true,
          notification: Notification.defaultObj().copyWith(
            title: AppConstants.defaultShortString,
            description: AppConstants.defaultLongString,
            // content: AppConstants.defaultLongString,
          ),
          id: '',
        );

  NotificationDetailsUiState copyWith({
    bool? isLoading,
    Notification? notification,
    String? id,
  }) =>
      NotificationDetailsUiState(
        isLoading: isLoading ?? this.isLoading,
        notification: notification ?? this.notification,
        id: id ?? this.id,
      );
}