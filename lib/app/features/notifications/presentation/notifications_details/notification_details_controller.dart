import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../domain/entities/notification.dart';
import '../../domain/use_cases/notifications_get_use_case.dart';
import '../../providers/notifications_get_use_case_provider.dart';
import 'ui/notification_details_ui_state.dart';

class NotificationDetailsController extends AutoDisposeNotifier<NotificationDetailsUiState> {
  @override
  NotificationDetailsUiState build() {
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

  NotificationDetailsUiState _onInit() => NotificationDetailsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required String id,
  }) {
    state = state.copyWith(
      id: id,
    );
  }

  void get({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final notificationsGetUseCase = ref.read(
      notificationsGetUseCaseProvider,
    );

    state = state.copyWith(
      isLoading: true,
    );

    final result = await notificationsGetUseCase.call(
      Params(
        id: state.id,
      ),
    );

    result.fold(
      (Failure failure) async {
        state = state.copyWith(
          isLoading: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<Notification> dataState) async {
        state = state.copyWith(
          isLoading: false,
          notification: dataState.data,
        );
      },
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
