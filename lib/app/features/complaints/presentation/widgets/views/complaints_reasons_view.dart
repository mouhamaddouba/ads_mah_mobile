import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/complaints_controller_provider.dart';
import 'complaints_reasons_input_view.dart';
import 'complaints_reasons_navigation_view.dart';

class ComplaintsReasonsView extends ConsumerWidget {
  const ComplaintsReasonsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final complaintReasonIdToComplaintReason = ref.watch(
      complaintsControllerProvider.select(
        (value) => value.complaintReasonIdToComplaintReason,
      ),
    );

    final currentShownReasons = ref.watch(
      complaintsControllerProvider.select(
        (value) => value.currentShownReasons,
      ),
    );

    final parentTitle = complaintReasonIdToComplaintReason[currentShownReasons.first.parent?.id]?.title;

    return Column(
      children: [
        // Title
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppTextWidget(
            parentTitle ?? context.localization.chooseAReason,
            fontWeight: FontWeight.w800,
            fontSize: AppDimensions.fontSize20,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Reason input
        ComplaintsReasonsInputView(
          reasons: currentShownReasons,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Navigation
        const ComplaintsReasonsNavigationView(),
      ],
    );
  }
}