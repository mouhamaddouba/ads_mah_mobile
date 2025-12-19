import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../domain/entities/complaint_reason.dart';
import '../../providers/complaints_controller_provider.dart';

class ComplaintsReasonsInputView extends ConsumerWidget {
  final List<ComplaintReason> reasons;

  const ComplaintsReasonsInputView({
    super.key,
    required this.reasons,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedComplaintReasonIdToSelectedSubReasonId = ref.watch(
      complaintsControllerProvider.select(
        (value) => value.selectedComplaintReasonIdToSelectedSubReasonId,
      ),
    );

    if (reasons.isNullOrEmpty) {
      return Placeholder();
    }

    final reasonChildrenWithChoose = [
      ComplaintReason.chooseObj(
        title: reasons.first.parent?.title ?? context.localization.chooseAReason,
      ),
      ...reasons,
    ];

    final selectedReasonId = selectedComplaintReasonIdToSelectedSubReasonId[reasons.first.parent?.id!];

    final selectedReason = () {
          // Root
          if (reasons.first.parent == null) {
            return reasonChildrenWithChoose.firstWhereOrNull(
              (
                ComplaintReason reason,
              ) {
                return reason.id == selectedComplaintReasonIdToSelectedSubReasonId.keys.firstOrNull;
              },
            );
          }

          return reasonChildrenWithChoose.firstWhereOrNull(
            (
              ComplaintReason reason,
            ) {
              return reason.id == selectedReasonId;
            },
          );
        }() ??
        reasonChildrenWithChoose.first;

    // AppPrintUtils.appPrint('CURRENT SELECTED REASON ID $selectedReasonId');
    // AppPrintUtils.appPrint('CURRENT SELECTED REASON $selectedReason');

    return AppLabelValueWidget(
      label: context.localization.reason,
      valueWidget: AppCustomDropDownWidget<ComplaintReason>(
        isFirstItemChoose: true,
        values: reasonChildrenWithChoose,
        value: selectedReason,
        valuesTitles: [
          ...reasonChildrenWithChoose.map(
            (
              ComplaintReason reason,
            ) {
              return reason.title!;
            },
          ),
        ],
        onChanged: (
          ComplaintReason value,
        ) {
          final controller = ref.read(
            complaintsControllerProvider.notifier,
          );
          controller.updateSelectedReason(
            reason: reasons.first.parent,
            subReason: value,
          );
        },
      ),
      description: selectedReason.description ?? '',
      descriptionColor: AppColors.blue01,
      isRequired: true,
    );
  }
}