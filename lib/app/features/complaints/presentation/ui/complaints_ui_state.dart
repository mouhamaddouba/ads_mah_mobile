import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:flutter/material.dart';

import '../../core/values/enums/complaint_target_type_enum.dart';
import '../../domain/entities/complaint_reason.dart';

@immutable
class ComplaintsUiState {
  final bool isLoadingComplaintReasons;
  final bool isFailedLoadingComplaintReasons;
  final bool isSubmittingComplaint;
  final ComplaintTargetTypeEnum target;
  final int? adIdValue;
  final int? complaintAboutUserIdValue;
  final List<ComplaintReason> complaintReasons;
  final Map<int, ComplaintReason> complaintReasonIdToComplaintReason;
  final Map<int, int?> selectedComplaintReasonIdToSelectedSubReasonId;
  final int currentShownReasonId;
  final String text;

  bool get isTextValid {
    return text.isNotNullOrEmpty;
  }

  List<ComplaintReason> get currentShownReasons {
    return complaintReasonIdToComplaintReason[currentShownReasonId]?.children ?? complaintReasons;
  }

  bool get isDoingOperation => isLoadingComplaintReasons || isSubmittingComplaint;

  int? get currentShownReasonParentId {
    return currentShownReasons.first.parent?.id!;
  }

  int? get selectedReasonId {
    if (currentShownReasonParentId == null) {
      return selectedComplaintReasonIdToSelectedSubReasonId.keys.firstOrNull;
    }

    return selectedComplaintReasonIdToSelectedSubReasonId[currentShownReasonParentId];
  }

  bool get isLeafReasonSelected {
    final reason = complaintReasonIdToComplaintReason[currentShownReasonId];

    if (reason == null) {
      return false;
    }

    return reason == leafReason;
  }

  ComplaintReason? get leafReason {
    if (selectedComplaintReasonIdToSelectedSubReasonId.isEmpty) {
      return null;
    }

    final selectedRootId = selectedComplaintReasonIdToSelectedSubReasonId.keys.firstOrNull;

    int? currentId = selectedRootId;

    while (currentId != null) {
      final reason = complaintReasonIdToComplaintReason[currentId];

      if (reason == null) {
        return null;
      }

      final selectedChildId = selectedComplaintReasonIdToSelectedSubReasonId[currentId];

      if (selectedChildId == null && reason.children.isNullOrEmpty) {
        return reason;
      }

      currentId = selectedChildId;
    }

    return null;
  }

  const ComplaintsUiState({
    required this.isLoadingComplaintReasons,
    required this.isFailedLoadingComplaintReasons,
    required this.isSubmittingComplaint,
    required this.target,
    required this.adIdValue,
    required this.complaintAboutUserIdValue,
    required this.complaintReasons,
    required this.complaintReasonIdToComplaintReason,
    required this.selectedComplaintReasonIdToSelectedSubReasonId,
    required this.currentShownReasonId,
    required this.text,
  });

  ComplaintsUiState.defaultObj()
      : this(
          isLoadingComplaintReasons: true,
          isFailedLoadingComplaintReasons: false,
          isSubmittingComplaint: false,
          target: ComplaintTargetTypeEnum.values.first,
          adIdValue: null,
          complaintAboutUserIdValue: null,
          complaintReasons: const [],
          complaintReasonIdToComplaintReason: const {},
          selectedComplaintReasonIdToSelectedSubReasonId: const {},
          // -1 = Root
          currentShownReasonId: -1,
          text: '',
        );

  ComplaintsUiState copyWith({
    bool? isLoadingComplaintReasons,
    bool? isFailedLoadingComplaintReasons,
    bool? isSubmittingComplaint,
    ComplaintTargetTypeEnum? target,
    int? adIdValue,
    int? complaintAboutUserIdValue,
    List<ComplaintReason>? complaintReasons,
    Map<int, ComplaintReason>? complaintReasonIdToComplaintReason,
    Map<int, int?>? selectedComplaintReasonIdToSelectedSubReasonId,
    int? currentShownReasonId,
    String? text,
  }) =>
      ComplaintsUiState(
        isLoadingComplaintReasons: isLoadingComplaintReasons ?? this.isLoadingComplaintReasons,
        isFailedLoadingComplaintReasons:
            isFailedLoadingComplaintReasons ?? this.isFailedLoadingComplaintReasons,
        isSubmittingComplaint: isSubmittingComplaint ?? this.isSubmittingComplaint,
        target: target ?? this.target,
        adIdValue: adIdValue ?? this.adIdValue,
        complaintAboutUserIdValue: complaintAboutUserIdValue ?? this.complaintAboutUserIdValue,
        complaintReasons: complaintReasons ?? this.complaintReasons,
        complaintReasonIdToComplaintReason:
            complaintReasonIdToComplaintReason ?? this.complaintReasonIdToComplaintReason,
        selectedComplaintReasonIdToSelectedSubReasonId: selectedComplaintReasonIdToSelectedSubReasonId ??
            this.selectedComplaintReasonIdToSelectedSubReasonId,
        currentShownReasonId: currentShownReasonId ?? this.currentShownReasonId,
        text: text ?? this.text,
      );
}