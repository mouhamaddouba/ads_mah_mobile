import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/utils/app_launcher_utils.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/view_models/notification_view_model.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/constants/enums/notification_types_enum.dart';
import '../../domain/entities/notification.dart';
import '../../providers/notifications_service_provider.dart';
import 'ui/notifications_ui_state.dart';

class NotificationsController extends AutoDisposeNotifier<NotificationsUiState> {
  @override
  NotificationsUiState build() {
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

  NotificationsUiState _onInit() => NotificationsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void getAll({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.isLoading) {
      return;
    }

    state = state.copyWith(
      isLoading: true,
    );

    final notificationsService = ref.read(
      notificationsServiceProvider,
    );
    final allNotifications = await notificationsService.getAll();
    allNotifications.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoading: false,
          viewModels: [],
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        List<Notification> notifications,
      ) async {
        final viewModels = notifications.map(
          (
            Notification notification,
          ) {
            return NotificationViewModel(
              data: notification,
            );
          },
        ).toList();

        state = state.copyWith(
          isLoading: false,
          viewModels: viewModels,
        );

        // await onSuccess(
        //   '',
        // );
      },
    );

    // final notificationsGetAllUseCase = ref.read(
    //   notificationsGetAllUseCaseProvider,
    // );
    //
    // state = state.copyWith(
    //   isLoading: !state.isPaging,
    // );
    //
    // final result = await notificationsGetAllUseCase.call(
    //   Params(
    //     pageSize: state.paging.pageSize,
    //     pageNumber: state.paging.pageNumber,
    //     withPaging: state.paging.withPaging,
    //     search: state.search,
    //     withDeleted: state.withDeleted,
    //     topic: state.typeTopicEnum.topic,
    //     type: state.typeTopicEnum.type,
    //   ),
    // );
    //
    // result.fold(
    //   (Failure failure) async {
    //     state = state.copyWith(
    //       isLoading: false,
    //       isPaging: false,
    //       viewModels: [],
    //     );
    //
    //     await onFailure(
    //       failure.message,
    //       DialogTypeEnum.error,
    //     );
    //   },
    //   (DataState<List<domain.Notification>> dataState) async {
    //     if (dataState.failure != null) {
    //       await onFailure(
    //         dataState.failure?.message ?? '',
    //         DialogTypeEnum.warning,
    //       );
    //     }
    //
    //     if (dataState is DoneState) {
    //       List<NotificationViewModel> newDataList = [];
    //
    //       if (state.paging.nextPage != -1) {
    //         newDataList = state.viewModels;
    //       }
    //
    //       final newViewModels = <NotificationViewModel>[];
    //
    //       dataState.data.map(
    //         (element) {
    //           newViewModels.add(
    //             NotificationViewModel(
    //               data: element,
    //             ),
    //           );
    //         },
    //       ).toList();
    //
    //       newDataList.addAll(
    //         newViewModels,
    //       );
    //
    //       state = state.copyWith(
    //         viewModels: newDataList,
    //         paging: dataState.paging,
    //         isLoading: false,
    //         isPaging: false,
    //       );
    //     }
    //   },
    // );
  }

  void toUrl({
    String? url,
  }) {
    if (url == null) {
      return;
    }

    AppLauncherUtils.launchInBrowser(
      url,
    );
  }

  void getPage({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    if (state.isPaging || state.paging.nextPage == -1 || state.isLoading) {
      return;
    }

    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: state.paging.nextPage,
      ),
      isPaging: true,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void refresh({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      viewModels: NotificationViewModel.defaultObj().mockData,
      isPaging: false,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void onTypeTopicEnumTap({
    required NotificationsTypeTopicEnum typeTopicEnum,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    if (typeTopicEnum == state.typeTopicEnum) {
      return;
    }

    state = state.copyWith(
      typeTopicEnum: typeTopicEnum,
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      viewModels: NotificationViewModel.defaultObj().mockData,
      isPaging: false,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void search({
    required String searchText,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      search: searchText,
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      isPaging: false,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}