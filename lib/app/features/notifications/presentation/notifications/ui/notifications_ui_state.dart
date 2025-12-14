import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/features/notifications/core/constants/enums/notification_types_enum.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/view_models/notification_view_model.dart';

class NotificationsUiState {
  final bool isLoading;
  final bool isPaging;
  final Paging paging;
  final List<NotificationViewModel> viewModels;
  final NotificationsTypeTopicEnum typeTopicEnum;
  final String search;
  final bool withDeleted;

  NotificationsUiState({
    required this.isLoading,
    required this.isPaging,
    required this.paging,
    required this.viewModels,
    required this.typeTopicEnum,
    required this.search,
    required this.withDeleted,
  });

  NotificationsUiState.defaultObj()
      : this(
          isLoading: false,
          isPaging: false,
          paging: Paging.defaultObj().copyWith(
            pageSize: 10,
          ),
          viewModels: NotificationViewModel.defaultObj().mockData,
          typeTopicEnum: NotificationsTypeTopicEnum.all,
          search: '',
          withDeleted: false,
        );

  NotificationsUiState copyWith({
    bool? isLoading,
    bool? isPaging,
    Paging? paging,
    List<NotificationViewModel>? viewModels,
    NotificationsTypeTopicEnum? typeTopicEnum,
    String? search,
    bool? withDeleted,
  }) =>
      NotificationsUiState(
        isLoading: isLoading ?? this.isLoading,
        isPaging: isPaging ?? this.isPaging,
        paging: paging ?? this.paging,
        viewModels: viewModels ?? this.viewModels,
        typeTopicEnum: typeTopicEnum ?? this.typeTopicEnum,
        search: search ?? this.search,
        withDeleted: withDeleted ?? this.withDeleted,
      );
}