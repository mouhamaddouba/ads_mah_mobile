import 'package:ads_mah_mobile/app/features/complaints/presentation/widgets/views/complaints_reasons_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/complaints_controller_provider.dart';
import 'widgets/views/complaints_text_view.dart';

class ComplaintsContent extends ConsumerWidget {
  const ComplaintsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingComplaintReasons = ref.watch(
      complaintsControllerProvider.select(
        (value) => value.isLoadingComplaintReasons,
      ),
    );

    final isFailedLoadingComplaintReasons = ref.watch(
      complaintsControllerProvider.select(
        (value) => value.isFailedLoadingComplaintReasons,
      ),
    );

    final isLeafReasonSelected = ref.watch(
      complaintsControllerProvider.select(
        (value) => value.isLeafReasonSelected,
      ),
    );

    final isLeaf = isLeafReasonSelected;

    // Loading
    if (isLoadingComplaintReasons) {
      return const Center(
        child: AppProgressWidget(),
      );
    }

    // No data
    if (isFailedLoadingComplaintReasons) {
      return const SizedBox.shrink();
    }

    // Text
    if (isLeaf) {
      return const ComplaintsTextView();
    }

    // Reasons
    return const ComplaintsReasonsView();
  }
}