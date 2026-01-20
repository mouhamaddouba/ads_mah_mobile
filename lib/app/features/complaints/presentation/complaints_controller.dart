import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_print_utils.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/complaints/providers/complaints_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/values/enums/complaint_target_type_enum.dart';
import '../domain/entities/complaint_reason.dart';
import 'ui/complaints_ui_state.dart';

class ComplaintsController extends AutoDisposeNotifier<ComplaintsUiState> {
  @override
  ComplaintsUiState build() {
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

  ComplaintsUiState _onInit() => ComplaintsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required ComplaintTargetTypeEnum target,
    int? adIdValue,
    int? complaintAboutUserIdValue,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      target: target,
      adIdValue: adIdValue,
      complaintAboutUserIdValue: complaintAboutUserIdValue,
    );

    // ref.updateLastSeenStatus();

    await _getComplaintReasons(
      onSuccess: onSuccess,
      onFailure: onFailure,
    );
  }

  Future<void> _getComplaintReasons({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final complaintsService = ref.read(
      complaintsServiceProvider,
    );
    final result = await complaintsService.getAllComplaintReasons(
      targetValue: state.target,
    );
    await result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isLoadingComplaintReasons: false,
          isFailedLoadingComplaintReasons: true,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        List<ComplaintReason> complaintReasons,
      ) async {
        final complaintReasonIdToComplaintReason = _mapComplaintReasonIdToComplaintReason(
          complaintReasons,
        );

        state = state.copyWith(
          isLoadingComplaintReasons: false,
          complaintReasons: complaintReasons,
          complaintReasonIdToComplaintReason: complaintReasonIdToComplaintReason,
        );

        await onSuccess(
          '',
        );
      },
    );
  }

  Map<int, ComplaintReason> _mapComplaintReasonIdToComplaintReason(
    List<ComplaintReason> complaintReasons,
  ) {
    final complaintReasonIdToComplaintReason = <int, ComplaintReason>{};

    void helper(
      List<ComplaintReason> nodes,
    ) {
      for (final complaintReason in nodes) {
        complaintReasonIdToComplaintReason[complaintReason.id!] = complaintReason;

        if (complaintReason.children.isNotNullOrEmpty) {
          helper(
            complaintReason.children!,
          );
        }
      }
    }

    helper(
      complaintReasons,
    );

    return complaintReasonIdToComplaintReason;
  }

  void reasonsBack() {
    state = state.copyWith(
      currentShownReasonId: state.complaintReasonIdToComplaintReason[state.currentShownReasonId]?.parent?.id! ?? -1,
    );
  }

  void reasonsNext() {
    state = state.copyWith(
      currentShownReasonId: state.selectedReasonId,
    );
  }

  void textBack() {
    reasonsBack();
  }

  Future<void> submitComplaint({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      isSubmittingComplaint: true,
    );

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final authService = ref.read(
      authServiceProvider,
    );
    final userId = (await authService.user)?.id ?? -1;

    final complaintsService = ref.read(
      complaintsServiceProvider,
    );
    final result = await complaintsService.submitComplaint(
      targetValue: state.target,
      userIdValue: userId,
      reasonIdValue: state.leafReason!.id!,
      textValue: state.text,
      adIdValue: state.adIdValue,
      complaintAboutUserIdValue: state.complaintAboutUserIdValue,
    );
    await result.fold(
      (
        Failure failure,
      ) async {
        state = state.copyWith(
          isSubmittingComplaint: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (
        bool isSuccess,
      ) async {
        if (isSuccess) {
          state = state.copyWith(
            isSubmittingComplaint: false,
          );

          String message = localizations.complaintSentSuccessfully;

          if (state.target == ComplaintTargetTypeEnum.user) {
            message = localizations.complaintReceivedReviewPending;
          } else if (state.target == ComplaintTargetTypeEnum.ad) {
            message = localizations.complaintReceivedReviewPendingAd;
          }

          await onSuccess(
            message,
          );
        }
        if (!isSuccess) {
          state = state.copyWith(
            isSubmittingComplaint: false,
          );

          await onFailure(
            localizations.someErrorHappened,
            DialogTypeEnum.error,
          );
        }
      },
    );
  }

  void _clearSelectedReasonNestedSelectedChildren({
    required int? reasonId,
    required Map<int, int?> selectedComplaintReasonIdToSelectedSubReasonId,
  }) {
    if (reasonId == null) {
      selectedComplaintReasonIdToSelectedSubReasonId.clear();

      return;
    }

    final reason = state.complaintReasonIdToComplaintReason[reasonId];
    final reasonChildrenIds = reason?.children?.map(
      (
        ComplaintReason child,
      ) {
        return child.id!;
      },
    ).toList();

    if (reasonChildrenIds == null) {
      return;
    }

    for (final childId in reasonChildrenIds) {
      selectedComplaintReasonIdToSelectedSubReasonId.remove(
        childId,
      );
      _clearSelectedReasonNestedSelectedChildren(
        reasonId: childId,
        selectedComplaintReasonIdToSelectedSubReasonId: selectedComplaintReasonIdToSelectedSubReasonId,
      );
    }
  }

  void updateSelectedReason({
    required ComplaintReason? reason,
    required ComplaintReason? subReason,
  }) {
    final current = {
      ...state.selectedComplaintReasonIdToSelectedSubReasonId,
    };

    _clearSelectedReasonNestedSelectedChildren(
      reasonId: reason?.id!,
      selectedComplaintReasonIdToSelectedSubReasonId: current,
    );

    if (reason == null) {
      // Root
      current[subReason!.id!] = null;
    } else {
      current[reason.id!] = subReason?.id;

      if (subReason?.id == ComplaintReason.chooseObjId) {
        current[reason.id!] = null;
      }

      if (subReason != null) {
        current[subReason.id!] = null;
      }
    }

    if (subReason?.id == ComplaintReason.chooseObjId) {
      current.remove(
        ComplaintReason.chooseObjId,
      );
    }

    state = state.copyWith(
      selectedComplaintReasonIdToSelectedSubReasonId: current,
    );

    AppPrintUtils.appPrint(
      'SELECTED VALUES: ${state.selectedComplaintReasonIdToSelectedSubReasonId}',
    );
  }

  void updateText({
    required String text,
  }) {
    if (state.text == text) {
      return;
    }

    state = state.copyWith(
      text: text,
    );
  }

  ///endregion Events
}
